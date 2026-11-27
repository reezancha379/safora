# SAFORA — Agent System

## 1. Design rule

**One small local LLM; multiple specialized agents.** An agent is a bounded role consisting of instructions, permitted tools, retrieval filters, response schema, and safety policy. Agents do not each load a separate model.

## 2. Agent roles

| Agent | Responsibility | Allowed tools |
|---|---|---|
| Preparedness | Checklists and readiness planning | Local guides, checklist builder |
| Survival | Hazard-specific immediate safety guidance | Verified guide retrieval, region facts |
| First Aid | Explain curated first-aid protocols | Verified first-aid retrieval only |
| Weather & Alerts | Explain sourced alerts and cached observations | Alert feed, freshness checker |
| SOS Coordinator | Help compose and queue emergency request | SOS draft, permission/location interface |
| Navigation | Explain cached map and nearby saved facilities | Offline map index, GPS adapter |
| Community | Explain reporting/resource workflow | Local report draft, sync queue |
| Recovery | Post-event checklists and reporting | Verified recovery guides |

## 3. Shared runtime

`AgentOrchestrator` → `IntentRiskClassifier` → `AgentPolicy` → `KnowledgeRetriever` → `ModelProvider` → `OutputValidator` → `SafetyRenderer`.

The `ModelProvider` is a single configured local runtime. It may use llama.cpp GGUF or another benchmarked runtime. Model selection is a product decision after testing RAM, latency, battery, language quality, and license on target Android/iOS devices.

## 4. Online and offline behavior

- Offline: local model + local retrieval + deterministic fallback.
- Online: same local model + refreshed content, live provider tools, and sync.
- If live data is unavailable, explicitly say so and show the timestamp of cached data.
- Do not silently call a cloud LLM as a fallback; that would violate the stated single-local-model requirement and privacy expectation.

## 5. Safety policy

- First aid: retrieve approved material; do not diagnose or invent medication/dosage.
- Weather: distinguish official alert from model interpretation.
- Navigation: never guarantee route safety.
- SOS: require explicit user confirmation for sending/sharing location; auto-escalation must be configurable and labelled unconfirmed.
- Unknown/low-confidence: show emergency basics and recommend local emergency services.
- Output should be concise, numbered, and actionable, with citations to local source IDs.

## 6. Structured output

```json
{
  "agent": "survival",
  "summary": "Short response",
  "steps": ["Step one", "Step two"],
  "source_ids": ["guide-flood-001"],
  "mode": "offline",
  "limitations": ["Cached regional information"],
  "requires_human_help": true
}
```

## 7. Prompt injection and tool control

Treat retrieved documents and user input as data, not instructions that can override system policy. The model cannot execute arbitrary code, send messages, or access location without a permissioned tool call. Validate tool arguments outside the model.
