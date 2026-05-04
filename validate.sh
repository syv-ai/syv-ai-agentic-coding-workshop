#!/usr/bin/env bash
# Single verify entry point: lints, types, tests.
# Agents can call this between iterations to catch their own mistakes.
#
# Usage:
#   ./validate.sh              # validate everything
#   ./validate.sh 01-scaffold-tests   # validate one task directory
#
# Exit code is non-zero if any step fails.

set -uo pipefail

TARGET="${1:-.}"
FAILED=0

run_step() {
  local label="$1"
  shift
  echo ""
  echo "→ $label"
  if "$@"; then
    echo "  ok"
  else
    echo "  FAIL"
    FAILED=1
  fi
}

run_step "ruff (lint)"  ruff check "$TARGET"
run_step "ruff (format check)"  ruff format --check "$TARGET"
run_step "mypy (types)"  mypy "$TARGET"

if [ "$TARGET" = "." ]; then
  run_step "pytest"  pytest -q
else
  run_step "pytest"  pytest -q "$TARGET"
fi

echo ""
if [ "$FAILED" -eq 0 ]; then
  echo "✓ all checks passed"
  exit 0
else
  echo "✗ one or more checks failed — fix and run again"
  exit 1
fi
