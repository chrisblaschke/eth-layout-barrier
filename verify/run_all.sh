#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1

for script in check_timedep.py partner_identity.py far_pair.py slack_cube.py; do
  echo "Running $script"
  uv run --no-project --with sympy python "$script"
done
echo "ALL CHECKS PASSED"
