# Infosys Ed-Tech Platform

An enterprise ed-tech platform covering the full learning lifecycle: course
discovery and enrollment, content and video delivery, live classes,
assessments and proctored examinations, certification, AI tutoring, and the
analytics/data platform that ties it together.

This repository is a monorepo scaffold. It is organized by domain rather
than by technology, so each capability (learning, assessment, examination,
proctoring, AI, payments, ...) owns its own services, contracts, and
frontend surfaces.

## Repository layout

- `apps/` — frontend applications (learner web/mobile, instructor portal,
  admin portal, corporate/university portals, proctoring console, developer
  portal).
- `services/` — backend microservices, grouped by domain.
- `gateways/` — API gateway and edge routing per client type.
- `messaging/` — Kafka topics/schemas, RabbitMQ, Redis, WebSocket channels,
  dead-letter queues, and event contracts.
- `databases/` — schema ownership per datastore (Postgres, MongoDB,
  Elasticsearch, object storage, warehouse) and migrations.
- `media-platform/` — video ingestion/transcoding/streaming, document
  processing, CDN configuration.
- `integrations/` — third-party integrations (identity providers, video
  conferencing, payments, SIS/LMS, HRMS, credentialing, AI providers).
- `ai-platform/` — the AI gateway, LLM configuration, RAG pipeline, AI
  tutor, AI-assisted assessment/content generation, and AI safety.
- `infrastructure/` — Terraform, Kubernetes manifests/Helm charts,
  networking, and service mesh.
- `environments/` — per-environment configuration (local, development,
  testing, UAT, staging, production, DR).
- `deployment/`, `ci-cd/`, `testing/`, `observability/` — delivery and
  operational tooling.
- `data-platform/`, `ml-platform/` — analytics/data warehouse and ML model
  lifecycle.
- `api/` — OpenAPI, GraphQL, gRPC, and webhook contracts.
- `shared/` — cross-service libraries, contracts, and schemas.
- `docs/` — architecture, domain, API, operations, security, and compliance
  documentation.

See [ARCHITECTURE.md](./ARCHITECTURE.md) for the system diagrams and
[docs/](./docs/) for the detailed domain and architecture documentation.

## Getting started (local)

```bash
cp environments/local/.env.example environments/local/.env
make bootstrap
make up
```

This brings up local Postgres, MongoDB, Redis, Kafka, Elasticsearch, and
RabbitMQ via `environments/local/docker-compose.yml`. See the Makefile and
`Taskfile.yml` for the available development tasks, and `scripts/bootstrap/`
for first-time setup scripts.

## Status

This is a scaffolded repository structure. Services, apps, and
infrastructure modules are stubbed out and ready to be implemented
incrementally per domain.
