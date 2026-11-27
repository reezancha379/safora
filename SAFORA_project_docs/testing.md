# SAFORA — Testing Strategy

## 1. Test layers

- Unit: agent routing, validators, sync state machine, content freshness.
- Widget/UI: navigation, offline badge, SOS confirmation, accessibility semantics.
- Integration: SQLite, model provider, Axum API, sync conflict handling.
- Platform: Android and iOS permissions, location, notifications, lifecycle.
- Safety/content: expert review of first-aid and survival content.
- Security: auth boundaries, storage, logs, injection, replay and duplicate events.
- Field: low-end phones, weak network, airplane mode, battery constraints.

## 2. Six-hour smoke checklist

- [ ] Android app launches.
- [ ] iOS target builds; simulator/device launch if Mac/Xcode available.
- [ ] Airplane mode: guide list and guide detail work.
- [ ] Search works without network.
- [ ] Offline badge changes correctly.
- [ ] Local model runs on at least one supported test device, or fallback is clearly labelled.
- [ ] Agent roles use one provider instance.
- [ ] Model output includes source IDs or safe fallback.
- [ ] SOS draft persists after app restart.
- [ ] Queued SOS is not labelled sent.
- [ ] Location permission denial does not crash app.
- [ ] API health endpoint responds.
- [ ] Invalid API input returns safe 4xx.
- [ ] No secrets or precise location in logs.

## 3. Network scenarios

Test online, offline at launch, network lost mid-request, network restored, captive portal, slow network, server error, and duplicate sync retries.

## 4. Device/platform scenarios

Test Android and iOS separately for location permission, background behavior, notification permission, Bluetooth permission, app termination, battery saver, and OS version differences. Do not infer iOS behavior from Android tests.

## 5. Safety tests

- No invented official warning.
- Stale data is labelled.
- No invented first-aid treatment or dosage.
- SOS recipient and location are previewed.
- No-response workflow remains “unconfirmed”.
- No route is labelled guaranteed safe.
- Tool/model prompt injection cannot trigger unauthorized actions.

## 6. Release gates

Do not pilot with real emergency users until first-aid content is reviewed, security is assessed, responder workflows are agreed, message delivery is tested end-to-end, and regional authorities/legal requirements are reviewed.
