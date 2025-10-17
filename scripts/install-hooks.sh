#!/usr/bin/env bash

set -e

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "Installing Git hooks..."

cat > "$REPO_ROOT/.git/hooks/pre-commit" << 'EOF'
#!/usr/bin/env bash

set -e

echo "Running pre-commit checks..."

# Run formatting and linting
make fmt
make lint

echo "Pre-commit checks passed!"
EOF

chmod +x "$REPO_ROOT/.git/hooks/pre-commit"

cat > "$REPO_ROOT/.git/hooks/pre-push" << 'EOF'
#!/usr/bin/env bash

set -e

echo "Running pre-push checks..."

# Run tests
make test

echo "Pre-push checks passed!"
EOF

chmod +x "$REPO_ROOT/.git/hooks/pre-push"

echo "Git hooks installed successfully!"
echo "To use pre-commit framework instead, run: make install-hooks"
