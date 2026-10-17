---
name: icm-sync
description: For the maintainer of the agent-office template. Compares the office's ICM digest (_shared/icm-rules.md) with the upstream Interpretable Context Methodology conventions, proposes the changes to the digest, the desk kit, HR and the review checklist, and cuts a new template version with its CHANGELOG entry and desk migration. Use when the user asks whether ICM has changed, to sync with the method, or to release a new template version. Run it in the template repo, not in an office.
---

# icm-sync

Keeps the template in step with the method. Offices then pick the new version up with the skill `office-update`. Upstream: github.com/RinDig/Interpretable-Context-Methodology, file `_core/CONVENTIONS.md` (the paper: arXiv:2603.16021).

Paths start at the template root.

## 0. Is this the template?
`git remote -v` names a remote called `template`, or `staff.md` lists desks other than `hr/` → this is an office. Stop and suggest `office-update` instead: an office that edits its own digest drifts from the template.

## 1. What changed upstream
1. Read `icm_conventions:` and `icm_compared:` in the frontmatter of `_shared/icm-rules.md`.
2. Upstream history since that commit: `gh api 'repos/RinDig/Interpretable-Context-Methodology/commits?path=_core/CONVENTIONS.md'` (or a local clone and `git log <sha>..origin/main -- _core/CONVENTIONS.md`). Read the current file and the diff since `icm_conventions`.
3. If `icm_compared: never`, compare the whole upstream file with the digest, not only the diff.
Nothing changed and already compared → update `icm_compared:` to today, say so, and stop.

## 2. Map each change
For each upstream change (or each gap found in a full comparison), one row:

| Upstream | Digest today (`file:line`) | Proposed edit | Files touched | Desks must… |
|---|---|---|---|---|

Files touched: `_shared/icm-rules.md`, `_templates/desk/`, `hr/` stages and templates, `scripts/`. "Desks must…" is what an existing desk has to do (nothing, adopt, or change before it works again); it decides the version bump (`CHANGELOG.md` § Versioning).
Keep the office's own additions (desk.md, portability, persona, versions) unless upstream contradicts them; a contradiction is a row for the user to decide.

**Gate 1**: the user strikes or amends rows.

## 3. Apply and release
1. Apply the approved rows. Keep the size budgets of `_shared/icm-rules.md` § Review checklist.
2. Frontmatter of `_shared/icm-rules.md`: `icm_conventions:` = the upstream commit compared, `icm_compared:` = today.
3. Bump `VERSION` and add the `CHANGELOG.md` entry: Changed, ICM (upstream commit), and **Desk migration**: one checkable item per thing a desk must do, written so HR can turn it into a review finding.
4. HR's own desk is part of the template: if its factory changed, bump `version` in `hr/desk.md` and set its `template:` to the new `VERSION`.
5. Checks: `grep -rnE '\{\{[A-Z][^}]*\}\}'` only in `_templates/desk/` and `themes/_template/`; `scripts/status.sh` and `scripts/staff.sh --check` run; `python3 -m py_compile scripts/lib/office.py`.

**Gate 2**: the user reads the CHANGELOG entry and the diff, then approves the commit (and, separately, any tag or push).
