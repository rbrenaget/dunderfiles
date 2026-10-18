---
stage: 03_reorganize
status: draft        # draft | approved
desk_version: {stamped}  # scripts/stamp.sh fills these three
office_version: {stamped}
model: {stamped}
---

# {date} — reorganisation lot

## Health
{the lint line, and the report: ../library/_reports/lint-<date>.md}

## Operations
One row per operation; `[ ]` strikes it. Kinds: move, rename, merge, split, subfolder, map, supersede, archive. Deleting is never in a lot.

| ok | kind | notes | to | why |
|---|---|---|---|---|
| [x] | {kind} | {id, or ids} | {shelf/sub-folder, new id, survivor} | {one line} |

## Applied
{after the gate: what was done, then the heal line}
