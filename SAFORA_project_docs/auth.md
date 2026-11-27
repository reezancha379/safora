# SAFORA — Authentication & Authorization

## 1. Product decision

Core offline guides and basic preparedness must work without registration. Account creation is optional for sync, family sharing, and responder workflows.

## 2. User modes

- **Guest/local:** no account; local guides, local agent, local SOS draft.
- **Registered user:** optional sync and safety circle.
- **Responder:** verified organization membership and role-based access.
- **Administrator:** tightly controlled content and organization management.

## 3. Authentication

Prefer standards-based OIDC/OAuth2 using a reputable identity provider. Support passkeys where feasible and platform secure storage for tokens. Do not build custom password cryptography in the six-hour prototype.

## 4. Authorization

- Users can read/update their own profile and contacts.
- SOS records are visible only to the owner and explicitly authorized recipients/responders.
- Responder access is organization- and incident-scoped.
- Content publishers have separate signed publishing permissions.
- Administrative actions are audited.

## 5. Offline sessions

A previously authenticated user may use locally cached data. Offline access does not imply that the server session remains valid. Queue permitted actions locally and re-authorize when online. Do not store long-lived bearer tokens in plaintext.

## 6. Privacy and consent

- Ask for location only when needed.
- Show the exact location/recipient before SOS submission.
- Separate consent for family sharing, analytics, and emergency contact.
- Provide revoke, export, and delete controls.
- Minimize retention and avoid syncing private agent conversations by default.

## 7. Prototype boundary

For the hackathon, implement guest mode and local device identity. Do not represent a client-generated device ID as strong identity or use it to authorize access to sensitive responder data.
