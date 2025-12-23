.PHONY: help setup install install-dev test lint format security-check clean all

help: ## Show this help message
	@echo "Available commands:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "\033[36m%-20s\033[0m %s\n", $$1, $$2}'

setup: ## Set up the development environment
	uv sync --dev
	uv run pre-commit install

install: ## Install the package in production mode
	uv sync

install-dev: ## Install the package in development mode
	uv sync --dev

test: ## Run tests with coverage
	uv run pytest

lint: ## Run linting checks
	uv run ruff check .

format: ## Format code with ruff
	uv run ruff format .
	uv run ruff check --fix .

security-check: ## Run security checks with bandit
	uv run bandit -r src/

type-check: ## Run type checking (placeholder for mypy if needed)
	@echo "Type checking not configured yet. Add mypy if needed."

pre-commit: ## Run pre-commit hooks on all files
	uv run pre-commit run --all-files

clean: ## Clean up build artifacts and cache
	rm -rf build/
	rm -rf dist/
	rm -rf *.egg-info/
	rm -rf .pytest_cache/
	rm -rf .coverage
	rm -rf htmlcov/
	rm -rf .ruff_cache/
	find . -type d -name __pycache__ -delete
	find . -type f -name "*.pyc" -delete

all: format lint security-check test ## Run all checks (format, lint, security, test)

ci: lint security-check test ## Run CI checks (lint, security, test)