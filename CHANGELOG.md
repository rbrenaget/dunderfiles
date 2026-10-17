# Changelog

The template's versions. `VERSION` holds the current one; each desk's `desk.md` says which version it conforms to (`template:`), and every stage output says which one produced it (`office_version:`).

Versioning: **major** when desks must change before they work again (the interface in `_shared/icm-rules.md` § Portability, a required field, a renamed path); **minor** for new rules, stages or checklist rows a desk should adopt; **patch** for wording and fixes that ask nothing of desks.

Every entry has the same sections. **Desk migration** is what HR walks, per desk, in `03_performance-review` (skill `office-update`); "none" when desks have nothing to do.

## 0.1.0 — 2026-10-17
### Changed
- First version, extracted from a working office: themes, `office-setup`, HR with transfers, desk portability, versions and output stamps.
- Skills live in `.agents/skills/` (any harness); `.claude/skills` is a symlink to it for Claude Code.
### ICM
- Digest `_shared/icm-rules.md` written against upstream `_core/CONVENTIONS.md` at `2af74c5d65d2` (2026-03-04), not yet compared line by line (`icm_compared: never`).
### Desk migration
- none (first version). A desk built before agent-office follows `hr/stages/03_performance-review` against the full checklist, gets `version: 1` and `template: 0.1.0`, and its outputs made before stamps exist are marked by hand: `desk_version: legacy`, `office_version: legacy`, `model: unknown`.
