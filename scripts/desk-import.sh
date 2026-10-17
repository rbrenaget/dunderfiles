#!/usr/bin/env bash
# Unpacks a desk from another office into ./<desk>/ and reports its cast and needs; HR finishes the transfer (hr/stages/02_transfer).
# Usage: scripts/desk-import.sh <package.desk.tgz|folder> [--as <desk>]
set -euo pipefail
exec python3 "$(cd "$(dirname "$0")" && pwd)/lib/office.py" import "$@"
