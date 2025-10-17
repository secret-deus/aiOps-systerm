# Contributing to Ops Platform

Thank you for contributing to the ops platform!

## Development Setup

### Prerequisites

Make sure you have the following installed:

- Go 1.21+
- Python 3.11+
- Poetry (Python package manager)
- Node.js 20+ and pnpm 8+
- pre-commit (optional for Git hooks)

### Getting Started

1. Clone the repository
2. Install dependencies:
   ```bash
   make install
   ```
3. Install pre-commit hooks (optional):
   ```bash
   make install-hooks
   ```

## Development Workflow

### Running Tests

```bash
# All tests
make test

# Specific language
make test-go
make test-python
make test-node
```

### Linting and Formatting

```bash
# Lint all code
make lint

# Format all code
make fmt

# Specific language
make lint-go
make fmt-go
```

### Building

```bash
# Build all projects
make build

# Specific project
make build-go
make build-python
make build-node
```

### Running Applications

```bash
# Go control plane
make run-control-plane

# Python decision engine
make run-decision-engine

# Next.js web console (dev mode)
make dev-web-console
```

## Code Style

- **Go**: Follow standard Go conventions (gofmt, go vet)
- **Python**: Use Ruff for linting and formatting
- **TypeScript/Next.js**: Follow Next.js conventions and use ESLint + Prettier

## Commit Guidelines

- Write clear, concise commit messages
- Run tests before committing
- Pre-commit hooks will run linting/formatting checks

## Pull Request Process

1. Create a feature branch from `main`
2. Make your changes
3. Ensure all tests pass
4. Submit a pull request with a clear description

## Questions?

If you have questions, please open an issue or reach out to the team.
