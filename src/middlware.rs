use axum::Router;
use tower_http::trace::TraceLayer;

pub fn apply(router: Router) -> Router {
    router.layer(
        TraceLayer::new_for_http()
    )
}

corrected:
use axum::Router;
use tower_http::trace::TraceLayer;

pub fn apply<S>(router: Router<S>) -> Router<S>
where
    S: Clone + Send + Sync + 'static,
{
    router.layer(TraceLayer::new_for_http())
}

