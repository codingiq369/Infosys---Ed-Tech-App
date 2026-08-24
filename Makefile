.PHONY: bootstrap up down restart logs ps clean test lint migrate seed

# Local environment (see environments/local/docker-compose.yml)
COMPOSE_FILE := environments/local/docker-compose.yml

bootstrap: ## First-time setup: install deps, copy env, prepare local infra
	bash scripts/bootstrap/setup-local.sh

up: ## Start local infrastructure (Postgres, Mongo, Kafka, Redis, ES, RabbitMQ)
	docker compose -f $(COMPOSE_FILE) up -d

down: ## Stop local infrastructure
	docker compose -f $(COMPOSE_FILE) down

restart: down up ## Restart local infrastructure

logs: ## Tail local infrastructure logs
	docker compose -f $(COMPOSE_FILE) logs -f

ps: ## Show local infrastructure status
	docker compose -f $(COMPOSE_FILE) ps

clean: ## Stop local infrastructure and remove volumes
	docker compose -f $(COMPOSE_FILE) down -v

migrate: ## Run database migrations
	bash scripts/database/migrate.sh

seed: ## Seed local databases with test data
	bash scripts/database/seed.sh

test: ## Run unit tests across the workspace
	bash scripts/testing/run-unit-tests.sh

lint: ## Run lint across the workspace
	echo "TODO: wire up workspace-wide lint (see apps/*/package.json)"

help: ## Show this help
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-15s\033[0m %s\n", $$1, $$2}'
