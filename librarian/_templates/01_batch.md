---
stage: 01_ingest
status: draft        # draft | approved
desk_version: {stamped}  # scripts/stamp.sh fills these three
office_version: {stamped}
model: {stamped}
---

# {id} — batch manifest

## What came in
{n files from <path>; placed by rules, classified by the model, already in the library, waiting for a converter.}

## Files
One row per file. `ok`: `[x]` files it, `[ ]` leaves it staged. `by`: rule, the model id, or human. A `?` left in type, shelf or id blocks the row.

<!-- BEGIN FILES -->
<!-- END FILES -->

## For the human
- {rows worth a look: doubtful classifications, possible personal data, candidates for access: local, files waiting for a converter}
