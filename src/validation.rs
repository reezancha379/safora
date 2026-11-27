
use crate::errors::AppError;

pub fn validate_message(
    message: &str,
) -> Result<(), AppError> {
    let message = message.trim();

    if message.is_empty() {
        return Err(AppError::Validation(
            "Message cannot be empty".into()
        ));
    }

    if message.len() > 500 {
        return Err(AppError::Validation(
            "Message cannot exceed 500 bytes".into()
        ));
    }

    Ok(())
}