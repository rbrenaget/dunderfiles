# Changelog

`VERSION` holds the current dunderfiles template version.

## 1.0.0

- Dunderfiles becomes Agent Home for standalone ICM workspaces.
  `agents/README.md` registers folders and separate Git repositories.
- Each workspace owns its entry point, stage contracts, checks and
  optional persona. The README documents creation with `icm-architect`
  and includes a prompt to set up the registry.
- The office setup, HR, casting, library, librarian and shared office
  scripts leave the template.
- Existing 0.2.0 offices can
  [migrate desks individually](docs/migrate-from-office.md) from a
  separate Agent Home checkout. The original workspace continues to hold
  office notes, memos, outputs and their provenance.

## 0.2.0 — 2026-10-18
### Changed
- The office library (`library/`, rules in `_shared/library.md`): one shared shelf of markdown notes with typed frontmatter, a lifecycle (draft → proposed → validated → stale → superseded/archived), generated indexes, an append-only `log.md` and `redirects.md`.
- `scripts/library.sh`: ingest any file or folder (converters used when installed: docling, defuddle, pandoc, markitdown), file approved batches, heal (links found again by id, alias or former path; moves recorded; stale notes; indexes), find, lint (broken links, personal data, orphans, duplicates, oversized shelves), move, rename, reuse, and a pre-commit hook that heals before every commit.
- New desk `librarian/`: `01_ingest` → `02_file`, and `03_reorganize` for reorganisation lots. Rules place what they can, a small model classifies the rest, the main model only does synthesis.
- `office.md`: `library`, `sync` and `publish` fields; `office-setup` asks for them, sync and publication stay optional and off by default.
- `scripts/status.sh` reports the library; the interface (`_shared/icm-rules.md` § Portability) adds `library/` and `scripts/library.sh`.
### ICM
- none
### Desk migration
- Knowledge that outlives a unit (cards, how-tos, decisions) is proposed in `library/inbox/` (`_shared/library.md` § Proposing to it) instead of a desk-only shelf; a desk that keeps its own shelf says why in its `AGENTS.md` (private data, for instance).
- A stage that looks knowledge up reads `library/index.md` or `scripts/library.sh find`, and logs what helped with `scripts/library.sh reuse <id> --desk <desk>`.

## 0.1.0 — 2026-10-17
### Changed
- First version, extracted from a working office: themes, `office-setup`, HR with transfers, desk portability, versions and output stamps.
- Skills live in `.agents/skills/` (any harness); `.claude/skills` is a symlink to it for Claude Code.
### ICM
- Digest `_shared/icm-rules.md` written against upstream `_core/CONVENTIONS.md` at `2af74c5d65d2` (2026-03-04), not yet compared line by line (`icm_compared: never`).
### Desk migration
- none (first version). A desk built before dunderfiles follows `hr/stages/03_performance-review` against the full checklist, gets `version: 1` and `template: 0.1.0`, and its outputs made before stamps exist are marked by hand: `desk_version: legacy`, `office_version: legacy`, `model: unknown`.
