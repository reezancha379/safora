use axum::Router;
use tower_http::cors::{AllowOrigin, CorsLayer};
use axum::http::{
    header::{AUTHORIZATION, CONTENT_TYPE},
    HeaderValue,
    Method,
};

pub fn apply<S>(
    router: Router<S>,
    allowed_origins: &[String],
) -> Router<S>
where
    S: Clone + Send + Sync + 'static,
{
    let origins: Vec<HeaderValue> = allowed_origins
        .iter()
        .filter_map(|origin| origin.parse().ok())
        .collect();

    let cors = CorsLayer::new()
        .allow_origin(AllowOrigin::list(origins))
        .allow_methods([
            Method::GET,
            Method::POST,
            Method::PUT,
            Method::PATCH,
            Method::DELETE,
            Method::OPTIONS,
        ])
        .allow_headers([
            AUTHORIZATION,
            CONTENT_TYPE,
        ]);

    router.layer(cors)
}

