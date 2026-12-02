.PHONY: up down logs simulate smoke lint
up: ## Start the stack
	test -f .env || cp .env.example .env
	docker compose up -d
down: ## Stop the stack
	docker compose down
logs: ## Follow container logs
	docker compose logs -f --tail=100
simulate: ## Write fake attack events to logs/auth.log
	./scripts/simulate-attack.sh
smoke: ## Check endpoints
	./scripts/smoke.sh
lint: ## Local lint
	yamllint -c .yamllint .
	shellcheck scripts/*.sh
