# apis/ — Plate Platform Backend Services

This is the `plate-apis` submodule of the [plate-platform](../) umbrella. It contains all five Go microservices plus shared auth.

> **Read the umbrella [CLAUDE.md](../CLAUDE.md) first** — it documents the full architecture, ports, configs, and service map. This file covers what's specific to working *inside* `apis/`.

## Services

| Directory | Service | Port | Repo |
|---|---|---|---|
| `origin/` | Origin API | 8081 | plate-platform/origin-api |
| `assure/` | Assure API | 8085 | plate-platform/assure-api |
| `flows/` | Flows API | 8086 | plate-platform/flows-api |
| `workloads/` | Workloads API | 8088 | plate-platform/workloads-api |
| `agents-factory/` | Agents Factory API | 8089 | plate-platform/agents-factory-api |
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

**No external database.** State is stored as Kubernetes-native objects (annotations + ConfigMaps). If a PR introduces SQL, gorm, sqlx, or a migrations directory — challenge it. See [umbrella CLAUDE.md](../CLAUDE.md#storage-architecture) for the annotation/label scheme.

## Shared patterns

- **Huma** for OpenAPI-described HTTP handlers.
- **client-go** for Kubernetes access — typed clientset, label selectors, no client-side filtering.
- **Viper** for config (yaml + env var override).
- **plate-auth-common** for OIDC middleware — don't reinvent per-service.

## Subagent for code review

For reviews touching code here, prefer the `go-service-reviewer` subagent — it knows the K8s-native storage rules, Huma idioms, and GitHub/Gitea integration patterns.

## Submodule workflow

When committing changes here, use `/submodule-commit apis "<message>"` from the umbrella — it handles the detached-HEAD → checkout main → push → bump-pointer dance automatically.
