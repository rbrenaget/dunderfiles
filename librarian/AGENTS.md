# Librarian — files and keeps the office library

This desk takes any set of files (a folder, a download, an export, the proposals in the library inbox), converts them to markdown, classifies, indexes and files them into the office library, and keeps the library healthy: links repaired, indexes current, reorganisations proposed in lots. It is played by the character in `desk.md`.

Built on ICM: folders carry sequencing, hierarchy carries context, files carry state. If something needs explaining, it goes in that folder's `CONTEXT.md`. House rules: `../AGENTS.md` § House rules. Persona: `../_shared/persona.md`. The library's rules: `../_shared/library.md`.

## Where things live
| Path | What it holds |
|---|---|
| `desk.md` | who plays this desk, its version, what it needs (converters, a small model) |
| `CONTEXT.md` | the pipeline in one screen |
| `stages/` | `01_ingest` → `02_file`; `03_reorganize` on its own |
| `_shared/` | factory: `toolbox.md`, `classify.md` (types, ids, summaries, access, the cheap way), `prefile-rules.md` (placement without a model) |
| `_templates/` | the batch header and each stage's output |
| `batches/` | product: one folder per batch or reorganisation lot, `batches/<YYYY-MM-DD>-<slug>/` |
| `scripts/` | `status.sh` |
| `../library/` | the library itself (`library:` in `../office.md`) |
| `../scripts/library.sh` | ingest, file, heal, index, find, lint, move, rename, reuse, hook |

## Route by what just happened
| If | Go to | Then stop at |
|---|---|---|
| files or a folder to file, or proposals waiting in `../library/inbox/` | copy `_templates/batch.md` into `batches/<YYYY-MM-DD>-<slug>/`, then `stages/01_ingest/` | **Gate A**: the human approves the manifest, striking the rows they refuse |
| 01 approved | `stages/02_file/` | **Gate B**: the human skims the filing report |
| asked for a check-up, or the last reorganisation is a month old | `stages/03_reorganize/` | **Gate C**: the human approves the lot, striking the operations they refuse |
| asked to heal, reindex or search | `../scripts/library.sh heal`, `index`, `find` (automatic tier, no gate) | report |
| the human hands over a memo (`../scripts/memos.sh librarian` lists them) | read it, set its `status: taken` (`../_shared/memos.md`), then the first row | **Gate A** |
| asked for status | `scripts/status.sh`, `../scripts/library.sh lint` | report |

## The rules that never bend
- Nothing moves to the next stage until the human has read the last output.
- Originals are never touched, and nothing is deleted without its own explicit yes.
- A validated note's content changes only through an approved batch or lot (`../_shared/library.md` § What fixes itself).
- Classify cheaply: rules first, a small model for the rest, the main model only for synthesis (`_shared/classify.md`).
