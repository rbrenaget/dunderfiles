#!/usr/bin/env bash
# Stamps a stage output with what produced it (desk version, office version, model), or lists outputs to check.
# Usage: scripts/stamp.sh <output.md> --model <model id>   |   scripts/stamp.sh --check [desk]
set -euo pipefail
exec python3 "$(cd "$(dirname "$0")" && pwd)/lib/office.py" stamp "$@"
