# 01_ingest — inventory, convert, classify, propose

One job: turn a set of files (or the library inbox) into a batch manifest that says, row by row, where each file goes in the library.

## Inputs
- Working: the files or folder the human names (read where they are; never modified), or `../library/inbox/`
- Working: `batches/<id>/batch.md`
- Reference: `_shared/classify.md` (types, ids, summaries, access, the cheap way)
- Reference: `_shared/prefile-rules.md` (placement without a model)
- Reference: `../library/index.md`, and the shelf indexes only when a row hesitates between shelves
- Reference: `_shared/toolbox.md`

Do NOT load: the files end to end (the head of each is enough), whole shelves, other batches.

## Process
1. Copy `_templates/01_batch.md` into `batches/<id>/`.
2. `../scripts/library.sh ingest <path> --batch <id> --manifest batches/<id>/01_batch.md --rules _shared/prefile-rules.md`. It stages converted copies in `../library/sources/<id>/`, skips files already in the library, marks changed ones `update`, places what the rules know, and leaves `?` for the rest.
3. Classify the `?` rows per `_shared/classify.md` § The cheap way: a small model, about 20 rows at a time, reading only each staged file's first 60 lines. Fill type, shelf, id, title, summary, access, and set `by:` to the model id.
4. Read every row once: an id that reads badly, a summary that says nothing, an `access` that looks wrong. Note doubtful rows, possible personal data and files waiting for a converter in "For the human".
5. Fill "What came in" from the ingest summary, then stamp: `../scripts/stamp.sh batches/<id>/01_batch.md --model <your model id>`.

## Outputs
- `batches/<id>/01_batch.md` (`status: draft`, stamped)
- `../library/sources/<id>/` (staged copies and `_inventory.md`, generated)

## Human check — Gate A
Read "For the human", then scan the table: strike a row by turning `[x]` into `[ ]`, fix a cell in place. Set `status: approved`, then ask for 02.
