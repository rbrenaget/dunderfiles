#!/usr/bin/env bash
# The office library (_shared/library.md): ingest, file, heal, index, find, lint, move, rename, reuse, hook.
# Usage: scripts/library.sh <command> [options]     scripts/library.sh -h lists the commands
set -euo pipefail
exec python3 "$(cd "$(dirname "$0")" && pwd)/lib/library.py" "$@"
