SHELL := /bin/bash

GO_SERVICE_DIR := ops-platform/apps/control-plane
PY_APP_DIR := ops-platform/apps/decision-engine
NODE_APP_DIR := ops-platform/apps/web-console

.PHONY: help install install-go install-python install-node \
	install-hooks setup-go setup-python setup-node \
	lint lint-go lint-python lint-node \
	test test-go test-python test-node \
	fmt fmt-go fmt-python fmt-node \
	build build-go build-python build-node \
	run-control-plane run-decision-engine dev-web-console

help:
	@echo "Available targets:"
	@grep -E '^[^#[:space:]].*:' Makefile | awk -F: '{print "  " $$1}'

install: install-go install-python install-node

install-go:
	@echo "==> Installing Go dependencies"
	@cd $(GO_SERVICE_DIR) && go mod tidy

install-python:
	@echo "==> Installing Python dependencies via Poetry"
	@cd $(PY_APP_DIR) && poetry install

install-node:
	@echo "==> Installing Node.js dependencies via pnpm"
	@cd $(NODE_APP_DIR) && pnpm install

install-hooks:
	@pre-commit install --hook-type pre-commit
	@pre-commit install --hook-type pre-push

setup-go: install-go

setup-python: install-python

setup-node: install-node

lint: lint-go lint-python lint-node

lint-go:
	@echo "==> Checking Go formatting"
	@cd $(GO_SERVICE_DIR) && \
		GOFMT_OUT="$$(gofmt -l .)"; \
		if [ -n "$$GOFMT_OUT" ]; then \
			echo "Go files require formatting:"; \
			echo "$$GOFMT_OUT"; \
			exit 1; \
		fi
	@cd $(GO_SERVICE_DIR) && go vet ./...

lint-python:
	@echo "==> Running Ruff lint"
	@cd $(PY_APP_DIR) && poetry run ruff check .

lint-node:
	@echo "==> Running Next.js lint"
	@cd $(NODE_APP_DIR) && pnpm lint

fmt: fmt-go fmt-python fmt-node

fmt-go:
	@cd $(GO_SERVICE_DIR) && find . -name '*.go' -print0 | xargs -0 gofmt -w

fmt-python:
	@cd $(PY_APP_DIR) && poetry run ruff format .

fmt-node:
	@cd $(NODE_APP_DIR) && pnpm format

test: test-go test-python test-node

build: build-go build-python build-node

build-go:
	@cd $(GO_SERVICE_DIR) && go build ./...

build-python:
	@cd $(PY_APP_DIR) && poetry build

build-node:
	@cd $(NODE_APP_DIR) && pnpm build

test-go:
	@cd $(GO_SERVICE_DIR) && go test ./...

test-python:
	@cd $(PY_APP_DIR) && poetry run pytest

test-node:
	@cd $(NODE_APP_DIR) && pnpm test

run-control-plane:
	@cd $(GO_SERVICE_DIR) && go run ./cmd/control-plane

run-decision-engine:
	@cd $(PY_APP_DIR) && poetry run decision-engine

dev-web-console:
	@cd $(NODE_APP_DIR) && pnpm dev
