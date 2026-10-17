#!/usr/bin/env bash
# Memos waiting in the memos folder (office.md memos:), read from each file's frontmatter (_shared/memos.md).
# Usage: scripts/memos.sh [desk|human] [--all]     --all: every status, not only open and taken
set -euo pipefail
exec python3 "$(cd "$(dirname "$0")" && pwd)/lib/office.py" memos "$@"
