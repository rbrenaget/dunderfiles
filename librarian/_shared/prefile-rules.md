# Pre-filing rules — placement without a model

`library.sh ingest --rules` reads this table: the first glob that matches a file's path (relative to the folder ingested) gives its type and shelf, and the row is marked `by: rule`. Everything else is left `?` for classification (`classify.md`). Add a rule when the same kind of file keeps coming in: it saves tokens on every batch. A rule describes a folder or naming convention, never a single file.

| glob | type | shelf |
|---|---|---|
| `**/[12][0-9][0-9][0-9][01][0-9][0-3][0-9].md` | journal | journal |
| `**/[12][0-9][0-9][0-9]-[01][0-9]-[0-3][0-9].md` | journal | journal |
| `**/[Dd]aily/*` | journal | journal |
| `**/[Ww]eekly/*` | journal | journal |
| `**/[Pp]eople/*` | person | people |
| `**/[Aa][Dd][Rr]-*` | decision | decisions |
| `**/[Dd]ecisions/*` | decision | decisions |
| `**/[Hh]ow-to/*` | how-to | how-to |
| `**/[Rr]unbooks/*` | how-to | how-to |
