# apis/ — Plate Platform Backend Services

This is the `plate-apis` submodule of the [plate-platform](../) umbrella. It contains the Go microservices, the Node/Hono AI chat gateway, and shared auth.

> **Read the umbrella [CLAUDE.md](../CLAUDE.md) first** — it documents the full architecture, ports, configs, and service map. This file covers what's specific to working *inside* `apis/`.

## Services

| Directory | Service | Port | Repo |
|---|---|---|---|
| `origin/` | Origin API | 8081 | plate-platform/origin-api |
| `assure/` | Assure API | 8085 | plate-platform/assure-api |
| `flows/` | Flows API | 8086 | plate-platform/flows-api |
| `workloads/` | Workloads API | 8088 | plate-platform/workloads-api |
| `agents-factory/` | Agents Factory API | 8089 | plate-platform/agents-factory-api |
| `cost-api/` | Cost API (Go, Postgres) | 8090 | subdirectory of plate-apis, no separate repo yet |
| `ai-chat-api/` | AI Chat API (Node/Hono) | 3010 | plate-platform/ai-chat-api |
| `plate-auth/` | Shared OIDC middleware | — | plate-platform/plate-auth-common |

Each subdirectory is a Go module (or Node, for `ai-chat-api`) but they all live in this single git repo.

## Build & run

```bash
# Build all binaries from the umbrella root
make build-apis

# Or build one:
cd apis/workloads && go build -o workloads && ./workloads serve
```

## Storage discipline

**Default is no external database.** Onboarding/provisioning state is stored as Kubernetes-native objects (annotations + ConfigMaps); see [umbrella CLAUDE.md](../CLAUDE.md#storage-architecture) for the annotation/label scheme. New services should follow this rule.

**Documented exceptions** (don't challenge SQL/sqlx/migrations in these):

| Service | Why |
|---|---|
| `assure/` | Test-run history with rich queryability — token usage, step replay, durations. K8s objects aren't the right primitive for this scale of write-heavy structured data. Uses `golang-migrate/migrate/v4` + `jmoiron/sqlx` + pgx. |
| `cost-api/` | Financial ledger with audit-grade properties (idempotent inserts, pricing-snapshot, retention anchors, monthly reconciliation reports). K8s objects can't express the §10.2 idempotency or the §27 retention model. Uses the same Postgres stack as Assure. |

For any other service, the no-DB rule still applies — challenge a new SQL introduction.

## Shared patterns

- **Huma** for OpenAPI-described HTTP handlers.
- **client-go** for Kubernetes access — typed clientset, label selectors, no client-side filtering.
- **Viper** for config (yaml + env var override).
- **plate-auth-common** for OIDC middleware — don't reinvent per-service.

## Subagent for code review

For reviews touching code here, prefer the `go-service-reviewer` subagent — it knows the K8s-native storage rules, Huma idioms, and GitHub/Gitea integration patterns.

## Submodule workflow

When committing changes here, use `/submodule-commit apis "<message>"` from the umbrella — it handles the detached-HEAD → checkout main → push → bump-pointer dance automatically.
