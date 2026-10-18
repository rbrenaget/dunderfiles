#!/usr/bin/env bash
# Desk status, derived only from files on disk: the last NN_*.md in each unit folder and its `status:` frontmatter.
# Usage: scripts/status.sh
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
units_dir="batches"   # the product folder: one folder per batch
python3 - "$root" "$units_dir" <<'PY'
import glob, os, re, sys
root, units = sys.argv[1], sys.argv[2]
last_stage = max([int(os.path.basename(p)[:2]) for p in glob.glob(os.path.join(root, "stages", "[0-9][0-9]_*"))] or [0])
def status(path):
    m = re.search(r"^status:\s*([^\s#]+)", open(path).read(), re.M)
    return m.group(1) if m else "?"
rows = []
for unit in sorted(glob.glob(os.path.join(root, units, "*", ""))):
    name = os.path.basename(unit.rstrip("/"))
    outputs = sorted(glob.glob(os.path.join(unit, "**", "[0-9][0-9]_*.md"), recursive=True))
    if not outputs:
        rows.append((name, "-", "-", "run stage 01"))
        continue
    last = outputs[-1]
    st, nn = status(last), int(os.path.basename(last)[:2])
    if st == "?":
        nxt = "check the file: no status line"
    elif st == "draft":
        nxt = "gate: the human reads and approves it"
    elif nn >= 2:  # an ingestion batch ends at 02_file; a reorganisation lot is 03 alone
        nxt = "done"
    else:
        nxt = "run stage %02d" % (nn + 1)
    rows.append((name, os.path.relpath(last, unit), st, nxt))
if not rows:
    print("nothing in %s/ yet" % units)
    sys.exit()
head = ("unit", "last output", "status", "next")
widths = [max(len(r[i]) for r in rows + [head]) for i in range(4)]
for r in [head] + rows:
    print("  ".join(c.ljust(widths[i]) for i, c in enumerate(r)).rstrip())
PY
