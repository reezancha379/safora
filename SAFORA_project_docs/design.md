# SAFORA — Product & UX Design

## 1. Experience goals

- Calm, legible, low-cognitive-load interface.
- Emergency actions reachable in one or two taps.
- Offline state always visible.
- No false confidence: distinguish available, stale, queued, sent, and acknowledged.
- Accessible in sunlight, with large touch targets, screen-reader labels, scalable text, and high contrast.

## 2. Navigation

Bottom navigation:
1. **Home** — current status, quick actions, active alerts.
2. **Ask SAFORA** — agent chat and quick prompts.
3. **Guides** — offline survival and first-aid library.
4. **Map** — current location, saved places, downloaded regions.
5. **Profile** — safety circle, language, privacy, downloads, settings.

Persistent SOS entry point should be visible without obscuring core content. Confirm before transmitting location or contacting people, except for a clearly configured emergency workflow.

## 3. Key screens

### Home
- Connectivity badge: Online / Offline / Sync pending.
- Alert card with source and timestamp.
- Large actions: SOS, First Aid, Survival Guide, Find Help.
- Last sync and downloaded-content status.

### Ask SAFORA
- Agent selector or automatic routing.
- Quick prompts for flood, earthquake, bleeding, fire, heat, and preparedness.
- Response includes concise steps, source cards, content review date, and confidence/limitations.
- Offline mode label; no fabricated live data.

### Guides
- Search, hazard categories, language filter.
- Downloaded/offline badge.
- Content version and review date.
- Emergency steps are available without opening chat.

### SOS
- User chooses emergency type and optional note.
- Show location preview and accuracy.
- Choose recipients/channel.
- Status lifecycle: Draft → Queued offline → Sending → Sent → Acknowledged / Failed.
- Cancel or edit before sending.

### Map
- Permission explanation before location access.
- Show GPS accuracy and map-data age.
- Download region while online.
- Never imply a route is safe solely because routing software produced it.

## 4. Visual system

Use a restrained emergency-ready palette:
- Deep navy/charcoal for stable surfaces.
- Warm off-white backgrounds.
- Red reserved for immediate emergency actions.
- Amber for warnings and stale information.
- Green/teal for confirmed safe/available states, not general decoration.

Typography: system sans-serif, strong hierarchy, body text 16sp or equivalent where practical. Buttons and touch targets should be comfortably large.

## 5. Interaction states

Every network-backed view must support loading, empty, stale, offline, error, and success states. SOS must never collapse “queued” into “sent”. Alerts show source, issue time, expiry, and geographic scope.

## 6. Accessibility and localization

- Flutter localization resources from day one.
- Support RTL layouts even if initial languages are LTR.
- Avoid text embedded in images.
- Screen-reader semantics and keyboard navigation.
- Units, date/time, emergency numbers, and terminology are region-configurable.
- Translation of safety instructions requires human review.

## 7. Six-hour design boundary

Prioritize a coherent high-fidelity flow for Home → Guide/Agent → SOS. Map and profile can be functional but visually simpler. Do not spend the prototype window polishing every future feature.
