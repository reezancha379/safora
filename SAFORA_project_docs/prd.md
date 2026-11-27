# SAFORA — Product Requirements Document

**Product:** SAFORA  
**Working definition:** Offline-first AI-powered disaster preparedness, survival, and response platform  
**Platforms:** Android and iOS from the first release  
**Initial build target:** Six-hour hackathon prototype  
**Product ambition:** Global-ready architecture, starting with a configurable pilot region

## 1. Vision

Help people prepare before emergencies, make safer decisions during them, and coordinate recovery afterward—even when internet access is unavailable.

**Product promise:** Essential guidance remains available offline; connected features become richer online.

## 2. Problem

During floods, landslides, earthquakes, wildfires, storms, and other emergencies, people may lose access to internet services, trusted instructions, maps, and effective coordination. Existing tools are often fragmented or assume continuous connectivity.

## 3. Users

- Individuals and families in hazard-prone areas.
- Travellers and people unfamiliar with local emergency services.
- People with disabilities, older adults, and caregivers.
- Community volunteers and authorized responders.
- NGOs and public agencies (future partner-facing capabilities).

## 4. Product principles

1. Offline-first, not offline-only.
2. Android and iOS are first-class platforms.
3. One compact local language model, used by multiple specialist agent roles.
4. Safety-critical actions use deterministic logic and verified content—not unconstrained model output.
5. Clearly distinguish official alerts, community reports, and model-generated assessments.
6. Privacy by default; location sharing is explicit and revocable.
7. Global architecture with localization, region packs, units, time zones, and configurable emergency numbers.
8. Accessibility, low-bandwidth operation, and low-end device support.

## 5. MVP scope (six-hour prototype)

**Must demonstrate**
- Flutter app builds for Android and iOS (iOS build requires macOS/Xcode).
- SAFORA home screen and emergency dashboard.
- Offline survival and first-aid library with a small curated sample.
- One local LLM integration path behind a provider interface; if model runtime/device support is unavailable, show deterministic retrieval fallback and label it clearly.
- Specialized agent routing: Survival, First Aid, Preparedness, and Emergency Assistant roles sharing the same model and knowledge tools.
- Online/offline status indicator and graceful network transition.
- GPS location permission flow and map placeholder or cached sample map.
- SOS creation and local event persistence; real transmission only through a tested, consented channel.
- Rust/Axum backend health endpoint and basic API contract.
- Setup, tests, and demo instructions.

**Should demonstrate if time allows**
- Weather provider adapter with sample/mock data.
- Sync queue and retry.
- Offline map region download interface.
- English plus one additional locale scaffold.

**Out of scope for six hours**
- Guaranteed rescue delivery, production emergency dispatch, validated global hazard prediction, production BLE mesh, LoRa hardware integration, medical diagnosis, full global map coverage, app-store release, formal regulatory certification.

## 6. Functional requirements

| ID | Requirement | Priority | Acceptance evidence |
|---|---|---:|---|
| FR-01 | App launches on Android and iOS | P0 | Build/run on both target platforms or document host limitation |
| FR-02 | Browse emergency guides without network | P0 | Airplane-mode guide test passes |
| FR-03 | Search guides by hazard/topic | P0 | Search returns local content |
| FR-04 | Chat with specialist roles using one shared model interface | P0 | Same model provider invoked with different agent policies |
| FR-05 | If model unavailable, provide safe retrieval/rule fallback | P0 | Runtime-off test returns sourced guide, not fabricated answer |
| FR-06 | Clearly show online/offline state | P0 | Toggle network and observe state |
| FR-07 | Create SOS with timestamp and optional location | P0 | SOS saved locally and user sees delivery status = queued/not sent |
| FR-08 | Request location permission only when needed | P0 | Denial does not break core app |
| FR-09 | Sync queued events when connected | P1 | Mock API sync test |
| FR-10 | Display source, review date, and freshness for safety content | P0 | Guide metadata visible |
| FR-11 | Distinguish official alerts from community reports | P1 | Source/status labels shown |
| FR-12 | Support localization and accessibility | P1 | Strings externalized; scalable text and semantic labels |

## 7. Non-functional requirements

- Core guide access works without account and network.
- No silent SMS sending or hidden location tracking.
- No claim that an SOS was delivered until an acknowledgement is received.
- Encrypt sensitive local data where feasible; minimize stored personal data.
- API validates input, rate-limits public endpoints, and uses TLS in deployment.
- Model responses are bounded, cite local source IDs, and display uncertainty.
- App remains usable on constrained devices; benchmark model RAM/latency before choosing model size.
- Logs must not include precise location, medical details, tokens, or message contents by default.

## 8. Safety requirements

- First-aid content must be curated from recognized authorities and versioned.
- In an emergency, show direct emergency-service instructions appropriate to the configured region.
- The model must not invent dosages, procedures, hazard levels, shelter status, or rescue availability.
- Escalation from non-response is labelled **unconfirmed**; silence is not proof of danger.
- Evacuation routes are suggestions and may be stale; advise following local authorities.
- Never represent an AI-generated risk estimate as an official warning.

## 9. Success criteria for demo

1. Demonstrate a complete offline guide flow in airplane mode.
2. Demonstrate one local model response or an explicitly labelled retrieval fallback.
3. Demonstrate multiple agent roles sharing one model.
4. Demonstrate an SOS queued locally with honest delivery status.
5. Demonstrate online-to-offline transition without app failure.
6. Explain Android/iOS platform constraints and the next implementation milestones.

## 10. Release phases

- **Prototype:** six-hour demonstration.
- **Pilot:** one selected region, validated content, tested data integrations, responder agreements.
- **Global expansion:** regional content packs, localization, legal review, partner integrations, device compatibility testing.
