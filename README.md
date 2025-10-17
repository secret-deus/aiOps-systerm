# Ops Platform Monorepo

A multi-language monorepo for the operations platform, containing Go services, Python decision engine, and Next.js web console.

## Repository Structure

```
ops-platform/
├── apps/           # Applications
│   ├── control-plane/    # Go service for platform control
│   ├── decision-engine/  # Python ML/decision engine
│   └── web-console/      # Next.js web interface
├── pkg/            # Shared Go packages
├── deploy/         # Deployment configurations
├── docs/           # Documentation
└── config/         # Shared configuration files
```

## Prerequisites

- Go 1.21+
- Python 3.11+
- Node.js 20+ / pnpm 8+
- Make

## Quick Start

```bash
# Install dependencies
make install

# Run all tests
make test

# Run linting
make lint

# Run formatting
make fmt

# Build all projects
make build
```

## Development

### Go Services (control-plane)

```bash
# Run control-plane
make run-control-plane

# Test Go services
make test-go

# Lint Go code
make lint-go
```

### Python Decision Engine

```bash
# Set up Python environment
make setup-python

# Run decision engine
make run-decision-engine

# Test Python code
make test-python

# Lint Python code
make lint-python
```

### Next.js Web Console

```bash
# Install Node dependencies
make setup-node

# Run web console in dev mode
make dev-web-console

# Test Next.js app
make test-node

# Lint Next.js code
make lint-node

# Build for production
make build-web-console
```

## Pre-commit Hooks

Pre-commit hooks are configured to run formatting and linting checks before commits. Install them with:

```bash
make install-hooks
```

## License

See [LICENSE](LICENSE) file for details.
