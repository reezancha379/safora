# SAFORA — Debugging Guide

## 1. General workflow

1. Reproduce with exact device, OS, app version, network state, and steps.
2. Capture a minimal log with secrets and personal data removed.
3. Identify whether the failure is UI, local DB, model runtime, platform adapter, API, or provider.
4. Reproduce with a deterministic test or mock.
5. Fix the root cause, add a regression test, and document the result.

## 2. Rust/Axum

```bash
cargo fmt
cargo check
cargo test
RUST_LOG=debug cargo run
```

Common issues:
- Unresolved module: align `mod` declarations with filenames (`handlers.rs`, `response.rs`, `errors.rs`, `cors.rs`).
- Router generic mismatch: use generic `Router<S>` middleware signatures as appropriate.
- Address parse failure: avoid parsing hostnames as `SocketAddr`; bind/resolve host and port correctly.
- CORS preflight failure: inspect allowed origin, methods, and headers; CORS does not replace auth.
- Mobile cannot reach API: `127.0.0.1` points to the phone; use development machine LAN address and firewall rules.

## 3. Flutter

```bash
flutter doctor -v
flutter clean
flutter pub get
flutter analyze
flutter test
```

Check plugin compatibility, Android Gradle/JDK versions, iOS deployment target, CocoaPods, and permission declarations. Rebuild after native plugin or manifest changes.

## 4. Local model

Symptoms: slow first token, out-of-memory, model not found, unsupported operator, poor language quality.

Actions:
- Verify model checksum and file path.
- Check quantization/runtime compatibility.
- Reduce context length and thread count.
- Benchmark on target hardware.
- Do not silently switch to cloud inference.
- Keep a retrieval-only fallback and report model unavailable honestly.

## 5. Offline data and sync

Check SQLite migration version, outbox status, event UUID, retry count, expiry, server receipt, and clock skew. Make retries idempotent. Do not delete queued SOS records until the server receipt is confirmed and retention policy allows deletion.

## 6. Location and communications

- GPS may take time or fail indoors; display accuracy and allow manual location.
- Bluetooth requires permissions and compatible devices; background scanning is OS-constrained.
- SMS may require user interaction and cellular coverage; iOS apps cannot silently send ordinary SMS.
- A message in a local queue has not reached a responder.
- Never use test-only mock delivery in a live emergency workflow.

## 7. Privacy-safe diagnostics

Do not log tokens, phone numbers, exact coordinates, medical details, full SOS messages, or private chats. Use redacted request IDs and synthetic test data.
