#!/usr/bin/env bash
#
# Run code quality checks with ruff.
#
# Usage:
#   bash scripts/lint_check.sh
#

set -euo pipefail

echo "=== Running code quality checks ==="
echo ""

if ! command -v ruff &> /dev/null; then
    echo "Error: ruff not found. Install with: pip install ruff"
    exit 1
fi

echo "Running ruff linter..."
ruff check src/ --select E,F,W,I --ignore E501

echo ""
echo "Running ruff formatter check..."
ruff format src/ --check

echo ""
echo "✓ All checks passed!"
