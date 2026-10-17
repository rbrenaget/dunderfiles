#!/usr/bin/env bash
# Rewrites staff.md from every desk's desk.md: the desk is the one home of who it is.
# Usage: scripts/staff.sh [--check]     --check: exit 1 if the table is stale, change nothing
set -euo pipefail
exec python3 "$(cd "$(dirname "$0")" && pwd)/lib/office.py" staff "$@"
