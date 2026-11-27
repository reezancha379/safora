
use serde::Serialize;
use axum::Json;

#[derive(Serialize)]
pub struct ApiResponse<T> {
    pub success: bool,
    pub message: String,

    #[serde(skip_serializing_if = "Option::is_none")]
    pub data: Option<T>,
}

pub fn success<T: Serialize>(
    message: &str,
    data: T,
) -> Json<ApiResponse<T>> {
    Json(ApiResponse {
        success: true,
        message: message.to_string(),
        data: Some(data),
    })
}

pub fn failure<T>(
    message: &str,
) -> Json<ApiResponse<T>> {
    Json(ApiResponse {
        success: false,
        message: message.to_string(),
        data: None,
    })
}
