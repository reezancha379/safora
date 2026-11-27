
use axum::{
    extract::State,
    http::StatusCode,
    Json,
};
use serde::Deserialize;

use crate::{
    response::{ApiResponse, success},
    router::AppState,
    validation,
    errors::AppError,
};

pub async fn root(
    State(state): State<AppState>,
) -> Json<ApiResponse<serde_json::Value>> {
    success(
        "Welcome to the application",
        serde_json::json!({
            "application": state.config.app_name,
            "version": env!("CARGO_PKG_VERSION"),
        }),
    )
}

#[derive(Deserialize)]
pub struct EchoRequest {
    pub message: String,
}

pub async fn echo(
    Json(payload): Json<EchoRequest>,
) -> Result<Json<ApiResponse<serde_json::Value>>, AppError> {
    validation::validate_message(&payload.message)?;

    Ok(success(
        "Message received successfully",
        serde_json::json!({
            "message": payload.message,
        }),
    ))
}

pub async fn not_found() -> (StatusCode, Json<ApiResponse<()>>) {
    (
        StatusCode::NOT_FOUND,
        Json(ApiResponse {
            success: false,
            message: "Route not found".into(),
            data: None,
        }),
    )
}
