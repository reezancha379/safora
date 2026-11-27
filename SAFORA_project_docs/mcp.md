# SAFORA — Model Context Protocol (MCP) Plan

## 1. Purpose

MCP can provide a standardized interface between an AI host and approved tools. It is an integration option, not a requirement for core offline functionality.

## 2. Architecture

Keep the local agent orchestrator independent of MCP. Define internal typed tool interfaces first. Add an MCP adapter for online or local tools only where it adds value.

Potential tools:
- `search_verified_guides`
- `get_cached_alerts`
- `get_region_emergency_info`
- `get_saved_facilities`
- `create_sos_draft`
- `get_sync_status`

## 3. Safety boundaries

- The model may draft an SOS; a user action authorizes transmission.
- Location access requires platform permission and explicit tool invocation.
- No arbitrary shell, filesystem, or network tool for the model.
- Read-only tools by default.
- Tool arguments validated against strict schemas.
- MCP server identity, transport, permissions, and tool provenance must be visible.
- Treat tool output as untrusted data; it cannot override system safety policy.

## 4. Offline behavior

Core tools should be callable directly in-process without an MCP server. An MCP adapter can expose a subset of these tools when a local MCP runtime is available. Do not make offline guides depend on a network MCP server.

## 5. Six-hour scope

Document tool schemas and implement internal Rust/Dart interfaces. Defer a production MCP server until the core app, model runtime, and permission model are stable.
