# SAFORA — Development Setup

## 1. Required tools

- VS Code.
- Git.
- Flutter stable SDK and Dart.
- Android Studio / Android SDK / emulator or physical Android device.
- Rust stable toolchain and Cargo.
- Xcode on macOS for iOS builds and simulator/device signing.
- CocoaPods if required by selected Flutter plugins.
- Claude Code and/or ChatDev are optional coding assistants; review every change and run tests.

A Windows/Linux machine can build Android and run the Rust server, but cannot produce a native iOS build locally; use a Mac with Xcode or an authorized macOS CI runner.

## 2. Suggested initial commands

```bash
flutter doctor -v
rustc --version
cargo --version
git --version

# Create app if repository is not already initialized
flutter create --org org.safora --platforms=android,ios apps/mobile

# Run Flutter app
cd apps/mobile
flutter pub get
flutter run

# Run Rust API from service directory
cd services/api
cp .env.example .env
cargo run
```

## 3. Backend environment

```dotenv
APP_NAME=SAFORA
HOST=127.0.0.1
PORT=3000
RUST_LOG=info
ALLOWED_ORIGINS=http://localhost:5173
```

For a mobile device, `127.0.0.1` refers to that device, not the developer computer. Use the computer's LAN IP for local device testing and bind to `0.0.0.0` only on a trusted development network. Never expose an unauthenticated development server publicly.

## 4. Local model

1. Choose a compact model with a license suitable for redistribution.
2. Check supported quantization and runtime for Android and iOS.
3. Benchmark on the lowest target device.
4. Keep model files out of Git if large; document download and checksum.
5. Do not bundle a model until licensing and mobile memory use are checked.
6. Implement a provider interface and safe retrieval fallback.

## 5. VS Code

Recommended extensions: Flutter, Dart, rust-analyzer, Even Better TOML, YAML, GitLens, and Markdown support. Use workspace tasks for Flutter run, Cargo check, tests, and formatting.

## 6. Coding assistant workflow

- VS Code is the main workspace.
- Claude Code can implement a small, explicitly scoped task after reading the docs.
- ChatDev may be used for role-based planning/review if available, but avoid parallel agents editing the same files.
- Give each assistant acceptance criteria and ask it to report changed files and tests.
- Human reviews security, medical content, platform permissions, and generated dependencies.

## 7. First validation

```bash
cargo fmt --check
cargo check
cargo test
flutter analyze
flutter test
```

Run platform builds on actual target toolchains; these commands alone do not validate iOS background behavior, BLE, SMS, or emergency delivery.
