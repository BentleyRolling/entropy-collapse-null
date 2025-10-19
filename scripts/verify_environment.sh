#!/usr/bin/env bash
#
# Verify that the conda/pip environment is correctly set up.
#
# Usage:
#   bash scripts/verify_environment.sh
#

set -euo pipefail

echo "=== Verifying environment setup ==="
echo ""

REQUIRED_PACKAGES=(
    "numpy"
    "pandas"
    "matplotlib"
    "scipy"
    "scikit-learn"
)

MISSING=()

for pkg in "${REQUIRED_PACKAGES[@]}"; do
    echo -n "Checking for $pkg... "
    if python -c "import $pkg" 2>/dev/null; then
        VERSION=$(python -c "import $pkg; print($pkg.__version__)" 2>/dev/null || echo "unknown")
        echo "✓ ($VERSION)"
    else
        echo "✗ MISSING"
        MISSING+=("$pkg")
    fi
done

echo ""

if [ ${#MISSING[@]} -eq 0 ]; then
    echo "✓ All required packages installed!"
    echo ""
    echo "Python version:"
    python --version
    exit 0
else
    echo "✗ Missing packages: ${MISSING[*]}"
    echo ""
    echo "Install with:"
    echo "  conda env create -f environment.yml"
    echo "  conda activate eec-null"
    echo ""
    echo "Or with pip:"
    echo "  pip install -r requirements.txt"
    exit 1
fi
