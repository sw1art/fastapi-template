.PHONY: help install dev test lint format clean docker-up docker-down db-migrate db-upgrade db-downgrade

help: ## Show this help
	@echo "FastAPI Template - Python 3.13"
	@echo ""
	@echo "Usage:"
	@echo "  make [target]"
	@echo ""
	@echo "Targets:"
	@awk 'BEGIN {FS = ":.*?## "} /^[a-zA-Z_-]+:.*?## / {printf "  %-20s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

install: ## Install dependencies for development
	@echo "Installing dependencies..."
	pip install --upgrade pip setuptools wheel
	pip install -e ".[dev,test,db,redis,auth,monitoring,email]"
	pre-commit install

dev: ## Run development server with hot reload
	@echo "Starting development server..."
	uvicorn src.app.main:app --reload --host 0.0.0.0 --port 8000 --log-level info

test: ## Run tests with coverage
	@echo "Running tests..."
	pytest -v --cov=src/app --cov-report=term-missing --cov-report=html

test-fast: ## Run tests without coverage
	@pytest -v

lint: ## Run all linters
	@echo "Running linters..."
	ruff check src/app tests
	black --check src/app tests
	mypy src/app

format: ## Format code
	@echo "Formatting code..."
	ruff check --fix src/app tests
	black src/app tests
	isort src/app tests

clean: ## Clean project
	@echo "Cleaning..."
	find . -type d -name "__pycache__" -exec rm -rf {} +
	find . -type f -name "*.pyc" -delete
	find . -type f -name "*.pyo" -delete
	find . -type f -name "*.pyd" -delete
	find . -type f -name ".coverage" -delete
	find . -type d -name "*.egg-info" -exec rm -rf {} +
	find . -type d -name "*.egg" -exec rm -rf {} +
	find . -type d -name ".pytest_cache" -exec rm -rf {} +
	find . -type d -name ".mypy_cache" -exec rm -rf {} +
	find . -type d -name "htmlcov" -exec rm -rf {} +
	find . -type d -name ".ruff_cache" -exec rm -rf {} +

docker-up: ## Start all services with Docker Compose (for old Docker docker-compose)
	@echo "Starting Docker services..."
	docker compose up -d

docker-up-build: ## Build and start all services with Docker Compose
	@echo "Building and starting Docker services..."
	docker compose up --build -d

docker-down: ## Stop all Docker services
	@echo "Stopping Docker services..."
	docker compose down

docker-logs: ## Show Docker logs
	@docker compose logs -f

db-migrate: ## Create new migration
	@echo "Creating migration..."
	alembic revision --autogenerate -m "$(filter-out $@,$(MAKECMDGOALS))"

db-upgrade: ## Upgrade database to latest revision
	@echo "Upgrading database..."
	alembic upgrade head

db-downgrade: ## Downgrade database by one revision
	@echo "Downgrading database..."
	alembic downgrade -1

db-reset: ## Reset database (DANGER: deletes all data)
	@echo "Resetting database..."
	@read -p "Are you sure? This will DELETE ALL DATA! [y/N] " -n 1 -r; \
	echo; \
	if [[ $$REPLY =~ ^[Yy]$$ ]]; then \
		alembic downgrade base && \
		alembic upgrade head; \
	fi

security: ## Check for security issues
	@echo "Running security checks..."
	bandit -r src/app -c pyproject.toml
	safety check --file=pyproject.toml

precommit: ## Run pre-commit on all files
	@echo "Running pre-commit..."
	pre-commit run --all-files

init: install docker-up db-upgrade ## Initialize project (install + docker + db)

%:
	@: