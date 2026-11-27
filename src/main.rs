use std::sync::Arc;

#[tokio::main]
async fn main() {
    if let Err(error) = logging::init() {
        eprintln!("Failed to initialize logging: {error}");
        std::process::exit(1);
    }

    if let Err(error) = server::run().await {
        tracing::error!(error = %error, "SAFORA API stopped with an error");
        std::process::exit(1);
    }
}

mod config {
    use std::env;

    #[derive(Clone, Debug)]
    pub struct AppConfig {
        pub app_name: String,
        pub host: String,
        pub port: u16,
        pub cors_allowed_origins: Vec<String>,
    }

    impl AppConfig {
        pub fn from_env() -> Result<Self, String> {
            // A missing .env file is normal in deployed environments.
            let _ = dotenvy::dotenv();

            let app_name = env::var("APP_NAME").unwrap_or_else(|_| "SAFORA".to_owned());
            let host = env::var("HOST").unwrap_or_else(|_| "0.0.0.0".to_owned());
            let port = match env::var("PORT") {
                Ok(value) => value
                    .parse::<u16>()
                    .map_err(|_| "PORT must be a valid number from 1 to 65535".to_owned())?,
                Err(env::VarError::NotPresent) => 3000,
                Err(_) => return Err("PORT is not valid Unicode".to_owned()),
            };

            if host.trim().is_empty() {
                return Err("HOST must not be empty".to_owned());
            }
            if port == 0 {
                return Err("PORT must be greater than zero".to_owned());
            }

            let cors_allowed_origins = env::var("CORS_ALLOWED_ORIGINS")
                .unwrap_or_default()
                .split(',')
                .map(str::trim)
                .filter(|origin| !origin.is_empty())
                .map(str::to_owned)
                .collect();

            Ok(Self {
                app_name,
                host,
                port,
                cors_allowed_origins,
            })
        }
    }
}

mod logging {
    use tracing_subscriber::EnvFilter;

    pub fn init() -> Result<(), String> {
        let filter = EnvFilter::try_from_default_env().unwrap_or_else(|_| EnvFilter::new("info"));
        tracing_subscriber::fmt()
            .with_env_filter(filter)
            .try_init()
            .map_err(|error| error.to_string())
    }
}

mod response {
    use serde::Serialize;

    #[derive(Serialize)]
    pub struct ApiResponse<T> {
        pub success: bool,
        pub message: &'static str,
        pub data: Option<T>,
    }

    impl<T> ApiResponse<T> {
        pub fn success(message: &'static str, data: T) -> Self {
            Self {
                success: true,
                message,
                data: Some(data),
            }
        }
    }

    #[derive(Serialize)]
    pub struct ErrorResponse {
        pub success: bool,
        pub message: &'static str,
        pub code: &'static str,
    }
}

mod errors {
    use axum::{Json, http::StatusCode, response::IntoResponse};

    use crate::response::ErrorResponse;

    pub enum ApiError {
        BadRequest(&'static str),
    }

    impl IntoResponse for ApiError {
        fn into_response(self) -> axum::response::Response {
            let (status, code, message) = match self {
                Self::BadRequest(message) => (StatusCode::BAD_REQUEST, "BAD_REQUEST", message),
            };

            (
                status,
                Json(ErrorResponse {
                    success: false,
                    message,
                    code,
                }),
            )
                .into_response()
        }
    }
}

mod validation {
    use crate::{errors::ApiError, handlers::EchoRequest};

    const MAX_ECHO_LENGTH: usize = 2_000;

    pub fn validate_echo(request: &EchoRequest) -> Result<(), ApiError> {
        let message = request.message.trim();
        if message.is_empty() {
            return Err(ApiError::BadRequest("message must not be empty"));
        }
        if message.chars().count() > MAX_ECHO_LENGTH {
            return Err(ApiError::BadRequest("message exceeds the allowed length"));
        }
        Ok(())
    }
}

mod middleware {
    use std::time::Instant;

    use axum::{extract::Request, middleware::Next, response::Response};

    pub async fn trace_request(request: Request, next: Next) -> Response {
        // Avoid logging paths, query strings, headers, or request bodies that may contain
        // sensitive information.
        let method = request.method().clone();
        let started = Instant::now();
        let response = next.run(request).await;
        tracing::info!(
            method = %method,
            status = response.status().as_u16(),
            elapsed_ms = started.elapsed().as_millis(),
            "HTTP request completed"
        );
        response
    }
}

mod cors {
    use axum::http::HeaderValue;
    use tower_http::cors::CorsLayer;

    pub fn layer(origins: &[String]) -> Result<CorsLayer, String> {
        let mut layer = CorsLayer::new()
            .allow_methods([
                axum::http::Method::GET,
                axum::http::Method::POST,
                axum::http::Method::OPTIONS,
            ])
            .allow_headers([
                axum::http::header::CONTENT_TYPE,
                axum::http::header::AUTHORIZATION,
            ]);

        if !origins.is_empty() {
            let parsed = origins
                .iter()
                .map(|origin| {
                    HeaderValue::from_str(origin)
                        .map_err(|_| "CORS_ALLOWED_ORIGINS contains an invalid origin".to_owned())
                })
                .collect::<Result<Vec<_>, _>>()?;
            layer = layer.allow_origin(parsed);
        }

        Ok(layer)
    }
}

mod health {
    use axum::Json;
    use serde::Serialize;

    use crate::response::ApiResponse;

    #[derive(Serialize)]
    struct HealthStatus {
        status: &'static str,
    }

    pub async fn health() -> Json<ApiResponse<HealthStatus>> {
        Json(ApiResponse::success(
            "Service is healthy",
            HealthStatus { status: "ok" },
        ))
    }
}

mod handlers {
    use axum::{
        Json,
        extract::{State, rejection::JsonRejection},
        http::StatusCode,
        response::IntoResponse,
    };
    use serde::{Deserialize, Serialize};

    use crate::{AppState, errors::ApiError, response::ApiResponse, validation};

    #[derive(Serialize)]
    pub struct RootInfo {
        name: String,
        status: &'static str,
    }

    #[derive(Deserialize)]
    pub struct EchoRequest {
        message: String,
    }

    #[derive(Serialize)]
    struct EchoResponse {
        message: String,
    }

    pub async fn root(State(state): State<AppState>) -> Json<ApiResponse<RootInfo>> {
        Json(ApiResponse::success(
            "Welcome to the SAFORA API",
            RootInfo {
                name: state.app_name.to_string(),
                status: "ready",
            },
        ))
    }

    pub async fn echo(
        payload: Result<Json<EchoRequest>, JsonRejection>,
    ) -> Result<impl IntoResponse, ApiError> {
        let Json(request) =
            payload.map_err(|_| ApiError::BadRequest("invalid JSON request body"))?;
        validation::validate_echo(&request)?;

        Ok((
            StatusCode::OK,
            Json(ApiResponse::success(
                "Echo received",
                EchoResponse {
                    message: request.message,
                },
            )),
        ))
    }
}

mod router {
    use axum::{Router, routing::get, routing::post};

    use crate::{AppState, handlers, health, middleware};

    pub fn build(state: AppState, cors: tower_http::cors::CorsLayer) -> Router {
        Router::new()
            .route("/", get(handlers::root))
            .route("/health", get(health::health))
            .route("/api/echo", post(handlers::echo))
            .with_state(state)
            .layer(axum::middleware::from_fn(middleware::trace_request))
            .layer(cors)
    }
}

mod server {
    use std::sync::Arc;

    use crate::{AppState, config::AppConfig, cors, router};

    pub async fn run() -> Result<(), Box<dyn std::error::Error + Send + Sync>> {
        let config = AppConfig::from_env()?;
        let cors_layer = cors::layer(&config.cors_allowed_origins)?;
        let listener = tokio::net::TcpListener::bind((config.host.as_str(), config.port)).await?;
        let app = router::build(
            AppState {
                app_name: Arc::from(config.app_name.clone()),
            },
            cors_layer,
        );

        tracing::info!(
            app = %config.app_name,
            address = %listener.local_addr()?,
            "SAFORA API listening"
        );

        axum::serve(listener, app)
            .with_graceful_shutdown(shutdown_signal())
            .await?;
        Ok(())
    }

    async fn shutdown_signal() {
        #[cfg(unix)]
        {
            use tokio::signal::unix::{SignalKind, signal};

            if let Ok(mut terminate) = signal(SignalKind::terminate()) {
                tokio::select! {
                    result = tokio::signal::ctrl_c() => {
                        if let Err(error) = result {
                            tracing::warn!(error = %error, "Failed to listen for Ctrl-C");
                        }
                    }
                    _ = terminate.recv() => {}
                }
                tracing::info!("Shutdown signal received");
                return;
            }
        }

        if let Err(error) = tokio::signal::ctrl_c().await {
            tracing::warn!(error = %error, "Failed to listen for Ctrl-C");
        }
        tracing::info!("Shutdown signal received");
    }
}

#[derive(Clone)]
struct AppState {
    app_name: Arc<str>,
}
