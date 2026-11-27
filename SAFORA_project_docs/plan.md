# SAFORA — Six-Hour Development Plan

## Reality check

Six hours is enough for a focused hackathon prototype, not a production-grade global emergency platform. Global-ready means modular localization, region configuration, portable APIs, and cross-platform foundations—not verified global data or operational rescue coverage.

## Roles (combine if solo)

- Mobile/UI: Flutter screens and navigation.
- Rust/backend: Axum starter repair, health/config endpoints, API types.
- AI/data: local model adapter, agent policies, curated sample guides.
- Integration/test: offline mode, Android/iOS builds, demo script.

## Time-boxed schedule

| Time | Deliverable |
|---|---|
| 0:00–0:30 | Confirm scope, repo, toolchains, build target devices, assign owners |
| 0:30–1:15 | Flutter app shell, navigation, theme, Android/iOS launch |
| 1:15–2:00 | Offline SQLite guide store, search, seed content |
| 2:00–3:00 | One local model provider spike; agent policies share the provider; fallback path |
| 3:00–3:45 | SOS draft, permission flow, local outbox and honest status |
| 3:45–4:30 | Axum backend repaired; health/config and one sync endpoint |
| 4:30–5:15 | Online/offline transitions, integration, error states |
| 5:15–5:45 | Device tests, accessibility pass, bug fixes |
| 5:45–6:00 | Demo rehearsal, known limitations, screenshots/video backup |

## P0 cut line

If local model integration takes more than 45–60 minutes, keep the provider interface and a clearly labelled deterministic retrieval fallback. Do not fake model output. If iOS cannot be built because development is not on macOS with Xcode, preserve iOS project configuration and document that physical iOS validation remains outstanding.

## Definition of done

- App launches on Android and iOS build target.
- Offline guide can be opened in airplane mode.
- Agent roles share a single provider interface.
- Model unavailable path is safe and transparent.
- SOS is saved locally and status is accurate.
- Backend health endpoint responds.
- README includes exact run commands.
- Demo rehearsed with failure cases.
