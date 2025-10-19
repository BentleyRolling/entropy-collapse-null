#!/usr/bin/env bash
#
# Run smoke test with subsampled data (5% sample, ~30 sequences).
# Should complete in <5 minutes without GPU.
#
# Usage:
#   bash scripts/run_smoke.sh
#

set -euo pipefail

echo "=== Running smoke test (5% subsample) ==="
echo "Expected runtime: <5 minutes"
echo ""

# Create output directory
mkdir -p figures/smoke

# Run smoke test
time python -m src.cli smoke --run-dir runs/affordable --output-dir figures/smoke/

echo ""
echo "=== Smoke test completed ==="
echo "Output directory: figures/smoke/"
echo ""
echo "Generated files:"
ls -lh figures/smoke/*.png

echo ""
echo "✓ Smoke test passed! Full reproduction should work correctly."
