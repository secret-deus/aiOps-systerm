# Ops Platform Documentation

Documentation for the ops platform monorepo.

## Architecture

The ops platform is a multi-language monorepo consisting of:

- **control-plane**: Go-based service for platform orchestration
- **decision-engine**: Python-based ML/decision engine
- **web-console**: Next.js-based web interface

## Getting Started

See the root [README.md](../../README.md) for quickstart instructions.

## Components

### Control Plane (Go)

The control plane service is responsible for platform orchestration and control logic.

**Location**: `ops-platform/apps/control-plane`

**Key features**:
- Service orchestration
- State management
- API gateway

### Decision Engine (Python)

The decision engine processes data and makes intelligent decisions.

**Location**: `ops-platform/apps/decision-engine`

**Key features**:
- Decision pipeline
- Policy evaluation
- ML inference

### Web Console (Next.js)

The web console provides a user interface for platform management.

**Location**: `ops-platform/apps/web-console`

**Key features**:
- Dashboard
- Configuration UI
- Monitoring interface

## Development Workflow

1. Make changes in the relevant app directory
2. Run local tests: `make test`
3. Run linting: `make lint`
4. Pre-commit hooks will run automatically on commit

## Deployment

See `ops-platform/deploy/` for deployment configurations.
