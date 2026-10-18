# 03_reorganize — health report, reorganisation lot

One job: read the library's health and propose, in one lot, the reorganisation it needs; apply what the human approves.

## Inputs
- Working: `../library/_reports/lint-<YYYY-MM-DD>.md` (made in step 2)
- Working: `../library/index.md`, then only the shelf indexes the report points at
- Working: the notes named by a merge, split or supersede candidate, and nothing else
- Reference: `../_shared/library.md` § Lifecycle, § What fixes itself
- Reference: `_shared/classify.md` § Types (reclassifying)

Do NOT load: whole shelves, `../library/sources/`, past lots.

## Process
1. Create `batches/<YYYY-MM-DD>-reorg/` with `batch.md`, and copy `_templates/03_reorg.md` into it.
2. `../scripts/library.sh heal`, then `../scripts/library.sh lint`.
3. Turn the report into operations, one row each: `move` (wrong shelf), `rename` (bad id), `merge` (near-duplicates; the survivor named), `split` (a note doing two jobs), `subfolder` (a shelf past about 150 notes: name the sub-folders and what goes where), `map` (a cluster without an entry point), `supersede`, `archive`. Unresolved links and orphans get a row only when a target is clear. Deleting is never part of a lot.
4. Personal data flagged by lint goes first, as its own row: the fix is to remove it from the note.
5. Stamp the lot: `../scripts/stamp.sh batches/<id>/03_reorg.md --model <your model id>`.

## Outputs
- `batches/<YYYY-MM-DD>-reorg/03_reorg.md` (`status: draft`, stamped)

## Human check — Gate C
Strike the operations you refuse (`[x]` → `[ ]`), set `status: approved`. The librarian then applies the rest: `../scripts/library.sh move` and `rename` for the mechanical ones; merges, splits and maps by editing the notes (the approved lot is the gate for those edits); `heal` last. "Applied" lists what was done.
