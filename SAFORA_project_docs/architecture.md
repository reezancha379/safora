# SAFORA — System Architecture

## 1. Architecture summary

SAFORA is a mobile-first, offline-first system. Android and iOS ship from the beginning using Flutter, with native Kotlin/Swift adapters for platform capabilities. A Rust core contains shared domain logic and can be reused by the mobile app and the Axum server. The backend is an optional online synchronization and integration service; core guides and local assistance do not depend on it.

```text
Flutter UI (Android + iOS)
  ├── Feature modules: Home, Guides, Agent Chat, SOS, Map, Settings
  ├── Local persistence (SQLite)
  ├── Offline content + retrieval index
  ├── Local model runtime adapter
  ├── Sync/outbox
  └── Platform adapters
       ├── Android: Kotlin, location, notifications, BLE, permitted SMS intents
       └── iOS: Swift, Core Location, CoreBluetooth, notifications, message composer
             |
        Rust shared core (UniFFI / Dart FFI / platform bridge)
             |
       Online API (Rust + Axum)
         ├── Auth/session
         ├── Sync and event ingestion
         ├── Alert/provider adapters
         ├── Content metadata
         └── Observability
```

## 2. One-model, multi-agent design

Use one compact on-device LLM through a `ModelProvider` interface. Agent specializations are policies, tool permissions, retrieval scopes, output schemas, and safety checks—not separate models. The same local model runs offline and remains the default model online. When online, the app can fetch fresh data, sync content, and call authorized APIs; it does not silently switch to a different cloud LLM.

If a device cannot run the selected model, provide a transparent retrieval/rule-based fallback. Do not claim local inference where it is not actually available.

## 3. Runtime modes

- **Offline:** local database, downloaded guides, local model (if supported), cached maps, local SOS outbox.
- **Online:** all offline features plus content updates, weather/alert provider adapters, sync, responder services where integrated.
- **Degraded:** network exists but provider/model unavailable; show cached data and timestamps.

## 4. Technology choices

| Layer | Preferred | Alternatives to evaluate |
|---|---|---|
| Mobile UI | Flutter/Dart | Native Swift + Kotlin if platform needs demand |
| iOS native | Swift, Core Location, CoreBluetooth, Core ML | Flutter plugins |
| Android native | Kotlin, Android location/notifications/Bluetooth APIs | Flutter plugins |
| Shared logic | Rust | Dart for UI-only logic |
| Backend | Rust, Axum, Tokio | Go/FastAPI only if team constraints require |
| Local DB | SQLite via Drift or SQLCipher-compatible approach | Isar only after maintenance/security review |
| Model runtime | llama.cpp GGUF or platform-optimized runtime | LiteRT-LM, Core ML; benchmark before choosing |
| Maps | MapLibre + OSM-derived offline packs | Other licensed offline map SDKs |
| API schema | OpenAPI + JSON | Protobuf for internal messaging |
| Auth | OIDC/OAuth2 provider; guest mode for offline core | Passkeys where supported |
| Observability | tracing, privacy-safe crash reporting | OpenTelemetry |

“All available technologies” means assess suitable options, not add every framework. Keep the dependency surface small.

## 5. Model pipeline

1. Classify intent and risk with deterministic rules.
2. Select agent policy.
3. Retrieve approved local documents by locale, hazard, and version.
4. Build a constrained prompt with source snippets.
5. Invoke the single local model.
6. Validate structured output and safety constraints.
7. Attach source IDs and freshness metadata.
8. If inference fails, return a safe guide/search fallback.

## 6. Sync

Use an append-only local outbox with UUID event IDs, creation time, schema version, retry count, expiry, and delivery state. Server endpoints must be idempotent. Sync is resumable and should not block local actions.

## 7. Communication reality

- GPS positioning can work without internet when satellite signals are available.
- SMS requires cellular service; iOS apps cannot silently send ordinary SMS.
- Bluetooth/Wi-Fi peer relay is device-, OS-, permission-, and background-policy-dependent.
- LoRa requires compatible radios/gateways and local regulatory compliance.
- No communication path means no remote delivery. Show “saved on this device” rather than “sent”.

## 8. Deployment

Prototype: local dev server, environment-based config, no production secrets. Pilot: TLS, managed database, backups, rate limiting, monitoring, incident response, regional data agreements, and security review. Global rollout requires region-specific legal, data, emergency-service, and content validation.
