PYTHON := uv run --locked python
PYTEST := uv run --locked pytest

.PHONY: install run test check audit coverage browser-test clean

install:
	uv sync --locked --group dev

PORT ?= 8080

run:
	$(PYTHON) main.py --port $(PORT)

test:
	$(PYTEST) -q

check:
	uv run --locked ruff check .
	uv run --locked ruff format --check .
	uv run --locked mypy app main.py
	$(PYTEST) -q

coverage:
	uv run --locked coverage run -m pytest -q
	uv run --locked coverage report -m
	uv run --locked coverage json -o coverage.json

browser-test:
	uv run --locked --group browser pytest tests/browser -m browser -q

audit:
	uv sync --all-groups --locked
	uv run --all-groups --locked pytest -q tests/test_json_backend.py
	uv run --all-groups --locked pip-audit --local --progress-spinner off

clean:
	rm -rf .pytest_cache
	find . -type d -name __pycache__ -prune -exec rm -rf {} +
