#!/usr/bin/env bash
# Packs a desk's factory into exports/<desk>.desk.tgz for another office: product folder, gitignored files and secrets stay home (_shared/icm-rules.md § Portability).
# Usage: scripts/desk-export.sh <desk> [--out <dir>] [--check]     --check: only list references outside the interface
set -euo pipefail
exec python3 "$(cd "$(dirname "$0")" && pwd)/lib/office.py" export "$@"
