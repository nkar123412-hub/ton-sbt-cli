#!/bin/bash
set -e

PYTHON=${1:-python3}
REPO_ROOT=$(pwd)
VENV_PYTHON="$REPO_ROOT/.venv/bin/python"

echo "Creating virtual environment..."
$PYTHON -m venv .venv
$VENV_PYTHON -m pip install --upgrade pip
$VENV_PYTHON -m pip install -e ".[dev]"

echo ""
echo "Environment is ready."
echo "Activate with: source .venv/bin/activate"
echo "Run the CLI with: ./scripts/run.sh --help"
echo "Run tests with: ./scripts/test.sh"
