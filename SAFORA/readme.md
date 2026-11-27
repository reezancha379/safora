# SAFORA

Offline-first AI-powered disaster preparedness, survival, and response platform.

**Platforms:** Android + iOS from the beginning  
**Architecture:** Flutter + Rust shared core + Axum backend + one local LLM with specialist agent policies  
**Scope:** Global-ready foundations; localized, validated region packs

## Repository layout (target)

```text
safora/
├── apps/mobile/              # Flutter app
├── apps/android/             # Android native adapters (Kotlin)
├── apps/ios/                 # iOS native adapters (Swift)
├── crates/safora-core/       # Rust shared domain logic
├── services/api/             # Axum backend
├── ai/                       # model config, prompts, retrieval metadata
├── content/                  # reviewed guide packs by locale/region
├── docs/                     # product and engineering docs
└── scripts/
```

## Quick start

See [setup.md](setup.md). The uploaded Rust starter is a backend scaffold, not a complete SAFORA application. Review [integration.md](integration.md) before copying it into this repository.

## Core principles

- Essential guides work offline.
- One local model serves multiple specialized agents.
- Online mode adds current data and synchronization.
- SOS status is honest: queued is not sent; sent is not acknowledged.
- Safety content is sourced, reviewed, localized, and versioned.

## Documentation

Start with [prd.md](prd.md), then [architecture.md](architecture.md), [plan.md](plan.md), and [testing.md](testing.md).

## Six-hour demo target

A working Android/iOS Flutter shell, offline guides, agent-routing demonstration, local-model adapter or clearly labelled retrieval fallback, SOS outbox, and a running Axum health endpoint. This is a prototype—not a certified emergency-response service.
# safora
