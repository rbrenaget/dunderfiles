# 02_file — file approved rows, heal, index

One job: put the approved rows of a batch on their shelves, then let the library heal and reindex itself. Runs only when `01_batch.md` has `status: approved`.

## Inputs
- Working: `batches/<id>/01_batch.md` (approved, with the human's edits)
- Reference: `../_shared/library.md` § A note, § What fixes itself

Do NOT load: the staged files, the shelves, `_shared/classify.md` (classification is settled).

## Process
1. Copy `_templates/02_filing.md` into `batches/<id>/`.
2. `../scripts/library.sh file batches/<id>/01_batch.md`. It writes each note with its frontmatter and provenance, removes the staged copy, logs the batch, then runs `heal` (links, moves, stale notes, indexes).
3. Rows it refused (id taken, `?` left, staged file missing): fix the manifest only if the fix is mechanical (a free id); otherwise list them for the human.
4. `../scripts/library.sh lint` once; report only what this batch introduced (unresolved links, possible personal data).
5. Fill the report, set `outcome:` in `batch.md` (`done` when every approved row is filed), and stamp: `../scripts/stamp.sh batches/<id>/02_filing.md --model <your model id>`.

## Outputs
- the notes, on their shelves; `../library/index.md` and shelf indexes, `log.md`, `redirects.md` (generated)
- `batches/<id>/02_filing.md` (`status: draft`, stamped)

## Human check — Gate B
Skim "Filed" and open two or three notes at random: right shelf, readable summary, nothing private. Set `status: approved`; anything wrong becomes a row in the next reorganisation lot.
