use axum::{
    http::StatusCode,
    Json,
};
use crate::response::{ApiResponse, success};

pub async fn health_check()
    -> (StatusCode, Json<ApiResponse<serde_json::Value>>)
{
    (
        StatusCode::OK,
        success(
            "Application is healthy",
            serde_json::json!({
                "status": "healthy",
            }),
        ),
    )
}