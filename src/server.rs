use std::net::SocketAddr;
use tokio::net::TcpListener;
use tracing::info;

use crate::router::{self, AppState};

pub async fn start(
    state: AppState,
) -> Result<(), Box<dyn std::error::Error>> {
    let host = state.config.host.as_str();
    let port = state.config.port;

    let address: SocketAddr = format!("{host}:{port}").parse()?;

    // Initialize TCP listener
    let listener = TcpListener::bind(address).await?;

    info!("Server listening at http://{}", address);

    // Build application router
    let app = router::create(state);

    // Start server with graceful shutdown
    axum::serve(listener, app)
        .with_graceful_shutdown(shutdown_signal())
        .await?;

    info!("Server stopped.");

    Ok(())
}

async fn shutdown_signal() {
    let _ = tokio::signal::ctrl_c().await;
    info!("Shutdown signal received.");
}
