#!/usr/bin/env bash
# Office-wide status: every desk's own scripts/status.sh, then the memos waiting. Derived from files on disk only.
# Usage: scripts/status.sh
set -euo pipefail
exec python3 "$(cd "$(dirname "$0")" && pwd)/lib/office.py" status "$@"
