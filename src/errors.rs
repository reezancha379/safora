use axum::{
    http::StatusCode,
    response::{IntoResponse, Response},
    Json,
};
use crate::response::ApiResponse;

#[derive(Debug, thiserror::Error)]
pub enum AppError {
    #[error("{0}")]
    Validation(String),

    #[error("Internal server error")]
    Internal,
}

impl IntoResponse for AppError {
    fn into_response(self) -> Response {
        let (status, message) = match self {
            AppError::Validation(message) => {
                (StatusCode::BAD_REQUEST, message)
            }

            AppError::Internal => {
                (StatusCode::INTERNAL_SERVER_ERROR,
                 "Internal server error".to_string())
            }
        };

        let body = ApiResponse::<()> {
            success: false,
            message,
            data: None,
        };

        (status, Json(body)).into_response()
    }
} 