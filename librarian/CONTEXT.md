# Librarian — the pipeline

The flow in one line: take any files in, propose where each goes, file what the human approves, heal and reindex; now and then, propose a reorganisation lot.

| Stage | Job | Reads | Writes (in `batches/<id>/`) | Human gate |
|---|---|---|---|---|
| `01_ingest` | inventory, convert, classify, propose | the files, `_shared/classify.md`, `_shared/prefile-rules.md`, the library index | `01_batch.md` | **A**: approve the manifest |
| `02_file` | file approved rows, heal, index | 01 | `02_filing.md` | **B**: skim the filing report |
| `03_reorganize` | health report, reorganisation lot | `../library/_reports/lint-<date>.md`, shelf indexes | `03_reorg.md` | **C**: approve the lot |

```
batches/<YYYY-MM-DD>-<slug>/        the batch id is also ../library/sources/<id>/
├─ batch.md                        what came in, from where, outcome
├─ 01_batch.md  02_filing.md       an ingestion batch
└─ 03_reorg.md                     or a reorganisation lot, on its own
```

Factory (stable): `_shared/`, `_templates/`, `../_shared/library.md`. Product: `batches/`, and the library's shelves.

Automatic tier, no stage and no gate: `../scripts/library.sh heal` (after every filing, and before every commit once `library.sh hook` is installed).

Status is whatever exists: `scripts/status.sh` reads the last stage file of each batch; an ingestion batch is done at `02_filing.md` approved, a lot at `03_reorg.md` approved.
