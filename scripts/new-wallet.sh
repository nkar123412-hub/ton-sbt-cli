#!/bin/bash
set -e

REPO_ROOT=$(pwd)
VENV_PYTHON="$REPO_ROOT/.venv/bin/python"

export PYTHONPATH="$REPO_ROOT/src"

$VENV_PYTHON -m ton_sbt_tool wallet-new "$@"
