.PHONY: help setup install lint format test clean notebook-clear

help:  ## Show this help message
	@echo "Available commands:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-20s\033[0m %s\n", $$1, $$2}'

setup:  ## Set up development environment
	@echo "Setting up development environment..."
	pip install --upgrade pip
	pip install -r requirements.txt
	pip install pre-commit black isort flake8 pytest nbconvert
	pre-commit install
	@echo "✓ Development environment ready"

install:  ## Install package dependencies only
	pip install -r requirements.txt

lint:  ## Run code linters
	@echo "Running linters..."
	flake8 src/ tests/ --max-line-length=88 --extend-ignore=E203,W503
	@echo "✓ Linting complete"

format:  ## Format code with Black and isort
	@echo "Formatting code..."
	black src/ tests/
	isort src/ tests/
	@echo "✓ Code formatted"

format-check:  ## Check code formatting without modifying
	@echo "Checking code format..."
	black --check src/ tests/
	isort --check-only src/ tests/

test:  ## Run unit tests
	@echo "Running tests..."
	pytest tests/ -v
	@echo "✓ Tests complete"

test-cov:  ## Run tests with coverage report
	@echo "Running tests with coverage..."
	pytest tests/ -v --cov=src --cov-report=html --cov-report=term
	@echo "✓ Coverage report generated in htmlcov/"

notebook-clear:  ## Clear Jupyter notebook outputs
	@echo "Clearing notebook outputs..."
	jupyter nbconvert --clear-output --inplace notebooks/*.ipynb
	@echo "✓ Notebook outputs cleared"

notebook-run:  ## Run all notebooks top-to-bottom
	@echo "Running notebooks..."
	jupyter nbconvert --to notebook --execute --inplace notebooks/*.ipynb
	@echo "✓ Notebooks executed"

clean:  ## Clean up temporary files
	@echo "Cleaning up..."
	find . -type f -name "*.pyc" -delete
	find . -type d -name "__pycache__" -delete
	find . -type d -name ".pytest_cache" -delete
	find . -type d -name ".ipynb_checkpoints" -exec rm -rf {} + 2>/dev/null || true
	find . -type d -name "htmlcov" -exec rm -rf {} + 2>/dev/null || true
	find . -type f -name ".coverage" -delete
	@echo "✓ Cleanup complete"

pre-commit:  ## Run pre-commit hooks on all files
	pre-commit run --all-files

ci:  ## Run all CI checks locally
	@echo "Running all CI checks..."
	@$(MAKE) format-check
	@$(MAKE) lint
	@$(MAKE) test
	@$(MAKE) notebook-clear
	@echo "✓ All CI checks passed"

.DEFAULT_GOAL := help
