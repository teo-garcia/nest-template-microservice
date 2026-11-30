.DEFAULT_GOAL := help
.PHONY: help dev build start start-prod check lint-es lint-es-check lint-ts format format-check test test-e2e test-watch coverage db-generate db-migrate db-deploy db-studio

help: ## Show available commands
	@awk 'BEGIN {FS = ":.*## "} /^[a-zA-Z0-9_-]+:.*## / {printf "%-20s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

dev: ## Start the development server
	pnpm dev

build: ## Build the application
	pnpm build

start: ## Start the application
	pnpm start

start-prod: ## Start the production application
	pnpm start:prod

check: ## Run the project checks
	pnpm check

lint-es: ## Lint and fix
	pnpm lint:es

lint-es-check: ## Check lint
	pnpm lint:es:check

lint-ts: ## Check types
	pnpm lint:ts

format: ## Format files
	pnpm format

format-check: ## Check formatting
	pnpm format:check

test: ## Run tests
	pnpm test

test-e2e: ## Run end-to-end tests
	pnpm test:e2e

test-watch: ## Run tests in watch mode
	pnpm test:watch

coverage: ## Run tests with coverage
	pnpm coverage

db-generate: ## Generate database client
	pnpm db:generate

db-migrate: ## Apply development migrations
	pnpm db:migrate

db-deploy: ## Apply production migrations
	pnpm db:deploy

db-studio: ## Open database studio
	pnpm db:studio
