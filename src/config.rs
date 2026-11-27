use std::{env, error::Error};

#[derive(Clone, Debug)]
pub struct AppConfig {
    pub app_name: String,
    pub host: String,
    pub port: u16,
    pub allowed_origins: Vec<String>,
}

impl AppConfig {
    pub fn load() -> Result<Self, Box<dyn Error>> {
        let app_name = env::var("APP_NAME")
            .unwrap_or_else(|_| "My Web Application".into());

        let host = env::var("HOST")
            .unwrap_or_else(|_| "127.0.0.1".into());

        let port = env::var("PORT")
            .unwrap_or_else(|_| "3000".into())
            .parse::<u16>()?;

        if port == 0 {
            return Err("PORT must be between 1 and 65535".into());
        }

        let allowed_origins = env::var("ALLOWED_ORIGINS")
            .unwrap_or_else(|_| "http://localhost:5173".into())
            .split(',')
            .map(str::trim)
            .filter(|origin| !origin.is_empty())
            .map(String::from)
            .collect();

        Ok(Self {
            app_name,
            host,
            port,
            allowed_origins,
        })
    }
}
