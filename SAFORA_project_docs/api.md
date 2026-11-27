# SAFORA — API Contract

Base path: `/api/v1`. JSON over HTTPS. The uploaded Axum starter currently exposes `/`, `/health`, and `/api/echo`; the endpoints below are proposed contracts, not implemented routes.

## 1. Common response

```json
{
  "success": true,
  "message": "OK",
  "data": {},
  "request_id": "uuid"
}
```

Errors return appropriate HTTP status, stable error code, safe message, and request ID. Never return stack traces or secrets.

## 2. Initial endpoints

| Method | Path | Purpose | Auth |
|---|---|---|---|
| GET | `/health` | Liveness/readiness | Public, rate-limited |
| GET | `/api/v1/config` | App capabilities and region config | Optional |
| GET | `/api/v1/guides` | List guide metadata | Public |
| GET | `/api/v1/guides/{id}` | Fetch guide | Public |
| GET | `/api/v1/alerts` | Fetch available alert feed | Optional |
| POST | `/api/v1/sync/events` | Submit idempotent outbox events | Device/session |
| GET | `/api/v1/sync/changes?cursor=` | Fetch changes since cursor | Device/session |
| POST | `/api/v1/sos` | Submit SOS with explicit user action | Auth or short-lived guest token |
| GET | `/api/v1/sos/{id}` | Read own SOS status | Owner/authorized responder |

## 3. SOS request

```json
{
  "event_id": "client-generated-uuid",
  "event_type": "medical|flood|landslide|fire|earthquake|other",
  "message": "Optional short description",
  "location": {
    "latitude": 0.0,
    "longitude": 0.0,
    "accuracy_m": 25
  },
  "location_consent": true,
  "created_at": "2026-01-01T12:00:00Z",
  "expires_at": "2026-01-01T18:00:00Z"
}
```

Server response must say `received_by_server`, not `rescue_dispatched`, unless a real responder integration confirms dispatch.

## 4. Sync semantics

- Client-generated event UUID is the idempotency key.
- Server returns accepted, duplicate, rejected, or expired per event.
- Cursor-based change feed supports reconnect and pagination.
- Conflicts are explicit; never overwrite a newer local safety event silently.
- Use exponential backoff with jitter.

## 5. Security

- TLS only in deployed environments.
- OIDC/OAuth2 bearer token or scoped guest device token.
- Rate limit SOS and auth endpoints without preventing offline SOS creation.
- Validate coordinates, text length, enums, timestamps, payload size, and region.
- Audit privileged responder access.
- Do not put secrets in mobile app bundles.

## 6. OpenAPI

Generate and maintain an OpenAPI 3.1 document from the implemented contract. Add contract tests so Flutter and Axum agree on field names and error semantics.
