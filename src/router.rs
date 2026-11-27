use std::sync::Arc;
use axum::{
    routing::{get, post},
    Router,
};

use crate::{
    config::AppConfig,
    handlers,
    health,
    middleware,
};

#[derive(Clone)]
pub struct AppState {
    pub config: Arc<AppConfig>,
}

pub fn create(state: AppState) -> Router {
    let api = Router::new()
        .route("/", get(handlers::root))
        .route("/health", get(health::health_check))
        .route("/api/echo", post(handlers::echo))
        .fallback(handlers::not_found);

    let api = middleware::apply(api);

    crate::cors::apply(api, &state.config.allowed_origins)
        .with_state(state)
}

