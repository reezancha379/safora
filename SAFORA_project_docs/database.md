# SAFORA — Database Design

## 1. Principles

- Offline-first SQLite on device.
- Server database is authoritative only for synchronized shared records; local user actions remain available offline.
- UUID primary keys generated client-side.
- UTC timestamps plus original timezone where useful.
- Version every content item and sync event.
- Minimize sensitive data; encrypt sensitive local fields/storage using platform-backed keys.

## 2. Core tables

### `user_profile`
`id TEXT PK`, `display_name TEXT`, `locale TEXT`, `region_code TEXT`, `created_at TEXT`, `updated_at TEXT`.

Avoid collecting date of birth, identity documents, or medical history unless a later feature has a clear consent and retention basis.

### `trusted_contact`
`id TEXT PK`, `user_id TEXT`, `display_name TEXT`, `relationship TEXT`, `contact_value_encrypted BLOB`, `consent_status TEXT`, `created_at TEXT`.

### `guide`
`id TEXT PK`, `slug TEXT UNIQUE`, `title TEXT`, `hazard_category TEXT`, `locale TEXT`, `body_markdown TEXT`, `source_name TEXT`, `source_url TEXT`, `source_version TEXT`, `reviewed_at TEXT`, `expires_at TEXT NULL`, `content_version INTEGER`, `is_verified INTEGER`.

### `agent_session`
`id TEXT PK`, `agent_type TEXT`, `created_at TEXT`, `updated_at TEXT`, `mode TEXT`.

### `agent_message`
`id TEXT PK`, `session_id TEXT`, `role TEXT`, `content TEXT`, `created_at TEXT`, `model_id TEXT NULL`, `source_ids_json TEXT`, `safety_flags_json TEXT`. Apply local retention controls; do not sync chat by default.

### `sos_event`
`id TEXT PK`, `user_id TEXT NULL`, `event_type TEXT`, `message TEXT NULL`, `latitude REAL NULL`, `longitude REAL NULL`, `accuracy_m REAL NULL`, `location_consent INTEGER`, `created_at TEXT`, `status TEXT`, `expires_at TEXT NULL`.

### `sync_outbox`
`id TEXT PK`, `event_type TEXT`, `payload_json TEXT`, `created_at TEXT`, `attempt_count INTEGER`, `next_attempt_at TEXT`, `status TEXT`, `last_error_code TEXT NULL`.

### `alert`
`id TEXT PK`, `source_type TEXT`, `source_name TEXT`, `external_id TEXT NULL`, `hazard_type TEXT`, `severity TEXT`, `region_code TEXT`, `issued_at TEXT`, `expires_at TEXT NULL`, `body TEXT`, `verification_status TEXT`, `raw_payload_hash TEXT`.

### `map_pack`
`id TEXT PK`, `region_code TEXT`, `version TEXT`, `file_path TEXT`, `downloaded_at TEXT`, `size_bytes INTEGER`, `checksum TEXT`, `status TEXT`.

### `device_installation`
`id TEXT PK`, `platform TEXT`, `app_version TEXT`, `locale TEXT`, `last_sync_at TEXT NULL`, `created_at TEXT`.

## 3. Indexes

- `guide(locale, hazard_category, is_verified)`
- `alert(region_code, issued_at)`
- `sos_event(created_at, status)`
- `sync_outbox(status, next_attempt_at)`
- `agent_message(session_id, created_at)`

## 4. Server-side tables

Server may add `account`, `device`, `refresh_session`, `sync_receipt`, `responder_org`, `responder_membership`, `alert_source`, `audit_event`, and `rate_limit_bucket`. Keep exact location and health-related data out of server storage unless the user explicitly submits an SOS and the service has a documented retention policy.

## 5. Data lifecycle

- Local guides update as versioned packs.
- Expired alerts are hidden or marked expired, never silently presented as current.
- SOS outbox expires according to user-visible policy.
- User can clear chat history and local profile data.
- Server deletion requests propagate to backups according to published retention schedule.
- Backups must be encrypted and access-controlled.

## 6. Migration strategy

Use numbered SQLite migrations. Never edit a released migration; add a new one. Test upgrades from the previous app schema and interrupted migrations.
