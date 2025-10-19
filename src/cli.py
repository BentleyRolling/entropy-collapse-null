"""
Command-line interface for reproducing figures.

Usage:
    python -m src.cli reproduce --run-dir runs/affordable --output-dir figures/
    python -m src.cli smoke --run-dir runs/affordable --output-dir figures/smoke/
"""

import sys
from pathlib import Path
import argparse

from .figures import generate_all_figures


def main():
    parser = argparse.ArgumentParser(
        description='Reproduce figures for "No Evidence for Epistemic Entropy Collapse in Small Open Language Models"'
    )

    subparsers = parser.add_subparsers(dest='command', help='Command to run')

    # Reproduce command
    reproduce_parser = subparsers.add_parser('reproduce', help='Reproduce all figures from paper')
    reproduce_parser.add_argument(
        '--run-dir',
        type=str,
        default='runs/affordable',
        help='Path to run directory containing metrics CSVs (default: runs/affordable)'
    )
    reproduce_parser.add_argument(
        '--output-dir',
        type=str,
        default='figures/',
        help='Directory to save generated figures (default: figures/)'
    )

    # Smoke test command
    smoke_parser = subparsers.add_parser('smoke', help='Run fast smoke test with subsampled data')
    smoke_parser.add_argument(
        '--run-dir',
        type=str,
        default='runs/affordable',
        help='Path to run directory containing metrics CSVs (default: runs/affordable)'
    )
    smoke_parser.add_argument(
        '--output-dir',
        type=str,
        default='figures/smoke/',
        help='Directory to save smoke test figures (default: figures/smoke/)'
    )

    args = parser.parse_args()

    if args.command is None:
        parser.print_help()
        sys.exit(1)

    run_dir = Path(args.run_dir)
    output_dir = Path(args.output_dir)

    if not run_dir.exists():
        print(f"Error: Run directory not found: {run_dir}")
        sys.exit(1)

    smoke = (args.command == 'smoke')

    try:
        generate_all_figures(run_dir, output_dir, smoke=smoke)
        print("\n✓ Success!")
        return 0
    except Exception as e:
        print(f"\n✗ Error: {e}")
        import traceback
        traceback.print_exc()
        return 1


if __name__ == '__main__':
    sys.exit(main())
