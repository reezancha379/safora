# SAFORA — Integration Guide & Uploaded Source Review

## 1. Should the supplied source file be added?

**Yes—as a starting backend reference, not as a finished SAFORA backend.** The supplied text contains a Rust/Axum server scaffold with configuration, routing, health check, validation, logging, CORS, and an echo endpoint. It is useful for bootstrapping the API service.

Keep it in `services/api/` after repairing the module layout. Do not copy the text file wholesale into `main.rs`; split each module into its own `.rs` file and add tests.

## 2. Issues to fix before compiling

The supplied source has inconsistent module filenames and imports:

| `main.rs` declares/imports | Supplied filename | Required action |
|---|---|---|
| `handlers` | `handler.rs` | Rename to `handlers.rs` or change module declaration |
| `response` | `responser.rs` | Rename to `response.rs` |
| `errors` | `error.rs` | Rename to `errors.rs` or align imports |
| `cors` | `core.rs` (contains CORS code) | Rename to `cors.rs`; `core` is also a Rust keyword/context name worth avoiding |
| `router` imports `handlers` | `handler.rs` | Make module names consistent |
| `handler.rs` imports `errors::AppError` | `error.rs` | Align module name |

The source includes corrected generic signatures for middleware and CORS. Use those corrected versions consistently.

## 3. Additional compile/runtime checks

- `tokio::signal::ctrl_c()` requires Tokio's `signal` feature; the supplied Cargo features include `full`, which currently covers it, but verify dependency features after changes.
- `server.rs` parses `HOST:PORT` as a `SocketAddr`; hostnames such as `localhost` may not parse as an IP socket address. Prefer `TcpListener::bind((host, port))` or resolve `ToSocketAddrs`.
- CORS origin parsing currently silently drops invalid entries. Fail fast during config loading instead.
- `HOST=127.0.0.1` is appropriate for local-only server use, but physical mobile devices need a reachable LAN bind/address. Do not expose it publicly without TLS and auth.
- Validation says “500 bytes”; `str::len()` counts bytes, so the message is accurate, but consider Unicode-aware user-facing limits.
- `AppError::Internal` exists, but add structured logging with a request ID while keeping client error messages generic.
- The echo endpoint is a development test route; remove or protect it in production.
- CORS is not authentication or API security.
- Add request body limits, rate limiting, input validation, and integration tests before deployment.

## 4. Suggested Rust module tree

```text
services/api/
├── Cargo.toml
├── .env.example
└── src/
    ├── main.rs
    ├── config.rs
    ├── server.rs
    ├── router.rs
    ├── handlers.rs
    ├── response.rs
    ├── middleware.rs
    ├── errors.rs
    ├── logging.rs
    ├── cors.rs
    ├── health.rs
    └── validation.rs
```

## 5. Integration order

1. Normalize filenames and module declarations.
2. Run `cargo fmt`, `cargo check`, and `cargo test`.
3. Keep `/health`; remove or gate `/api/echo`.
4. Add `/api/v1/config`.
5. Add guide metadata endpoint.
6. Add idempotent sync endpoint.
7. Add authenticated SOS submission only after auth and privacy rules exist.
8. Connect Flutter via a typed API client.
9. Keep local storage and offline guides independent from server availability.

## 6. Mobile integrations

- Flutter owns shared UI and application flow.
- Swift adapter provides iOS-specific location, notifications, Bluetooth, and Core ML access.
- Kotlin adapter provides Android-specific location, notifications, Bluetooth, and supported background work.
- Rust shared core can be connected through UniFFI or a C ABI; choose one bridge and prove a minimal call before moving business logic.
- Verify each plugin's maintenance, license, permissions, and OS support before adoption.

## 7. Global integrations

Use provider adapters, not hard-coded country assumptions. Each region pack defines language, units, emergency contact guidance, hazard taxonomy, data providers, legal constraints, and content review owner. Do not ship global claims until data rights and source reliability are checked.
