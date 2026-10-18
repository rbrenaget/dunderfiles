# Classifying — what goes where, and how to decide cheaply

Read by stage `01_ingest` (and `03_reorganize` when reclassifying). The library's own rules (note format, lifecycle, privacy) are `../../_shared/library.md`; this file only decides the cells of a manifest row.

## Types
| type | The note… | Shelf |
|---|---|---|
| reference | states facts to look up: a config, a list, a spec, a glossary | `reference/` |
| how-to | tells how to do one task, step by step | `how-to/` |
| explanation | explains why or how something works: a concept, a course, an onboarding session | `explanations/` |
| decision | records a decision, its context and its alternatives | `decisions/` |
| known-issue | describes a problem, its symptoms and its fix or workaround | `known-issues/` |
| journal | is dated and personal to its author: daily, weekly, meeting notes | `journal/` |
| person | is about one person: role, team, what to ask them | `people/` |
| map | is an entry point that links notes of one topic | `maps/` |
Two types fit → the one that matches what a reader will come for; note the hesitation in "For the human". A shelf with sub-folders (its index shows `##` headings) → `shelf/sub-folder`.

## Cells
- **id**: kebab-case from the title, accents dropped, at most about six words, unique (the ingest proposal already is); a dated journal keeps its date (`2026-10-18`, or the original `20261018`).
- **title**: the note's own heading if it has one; otherwise a short noun phrase in `language` (`../../office.md`).
- **summary**: one sentence in `language`, at most 140 characters, saying what the note brings, not what it is ("Étapes pour faire tourner les clés d'intake sans coupure", not "Note sur les clés"). No names of customers, no emails, no IPs.
- **access**: `office` by default; `local` for anything personal or sensitive (evaluations, salaries, health, anything close to customer data). Never propose `shareable`: that is the human's call.
- **action**: leave what ingest wrote (`new`, `update`); an `update` keeps the existing id.

## The cheap way
1. Rules first: anything `prefile-rules.md` places costs nothing. A pattern seen three times in a batch is a rule to propose in "For the human".
2. Only the `?` rows go to a model, and only a small one: in Claude Code an Agent with `model: haiku`; in another harness its smallest model. About 20 rows per call, and for each row only the staged file's first 60 lines (`head -60 ../library/sources/<id>/<file>`), never the whole file.
3. The small model returns the cells; you paste them into the table and set `by:` to its model id.
4. The main model only re-reads the rows flagged as doubtful, and does synthesis work (maps, merges) in `03_reorganize`.
