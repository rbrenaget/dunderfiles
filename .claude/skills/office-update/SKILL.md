---
name: office-update
description: Update an existing agent office to a newer version of the agent-office template, then bring each desk up to it through HR reviews. Use when the user asks to update, upgrade or sync their office with the template, when scripts/status.sh says a desk is behind the office, or when a desk arriving from another office needs a newer template version.
---

# office-update

Two steps, each with its own gate: (A) merge the template's new version into this office (generic files only), (B) bring each desk to that version, one HR review per desk. Outputs already produced keep their stamps: they stay traceable to the version that made them.

Paths start at the office root. Chat in `office.md` `language`.

## 0. Preconditions
- `git status --porcelain` prints nothing: otherwise ask the user to commit or stash first (the merge must be reversible).
- A remote for the template: `git remote -v`. None → ask for its URL or path, then `git remote add template <url>`. A fresh clone still has the template as `origin`; use it as is.

## A. Merge the template
1. `git fetch template` (or `origin`), then compare `cat VERSION` with `git show template/main:VERSION`. Same → say the office is up to date and stop.
2. Read `git show template/main:CHANGELOG.md`: the entries after the local `VERSION`. Summarise them for the user: what changes, whether it is a major version (desks must change before they work again), and the § Desk migration items.

**Gate A**: the user approves the merge.

3. `git merge --no-ff template/main -m "Update agent-office <old> → <new>"` (needs the user's go-ahead for the commit; the gate above counts if they approved the merge knowingly). Conflicts, by file:
   - `staff.md` → take either side, then `scripts/staff.sh`.
   - `office.md` → keep this office's values; add any new field from the template with its default, and ask the user for its value when the default does not fit.
   - `hr/desk.md` → keep this office's cast fields (`character`, `role`, `voice`, `cast_from`); take the template's other fields.
   - Generic files (`AGENTS.md`, `_shared/`, `_templates/`, `scripts/`, `themes/` shipped by the template, `hr/` factory, `.claude/skills/`) → take the template's version, unless the user changed the file on purpose: show both sides and let them choose. Office-specific rules belong in a desk or in `office.md`, so say so when you see one here.
   - A desk folder of this office never conflicts: the template ships none but `hr/`.
4. `scripts/staff.sh`, `scripts/status.sh`, `python3 -m py_compile scripts/lib/office.py`. Every desk whose `template:` is older now shows "behind the office".

## B. Bring each desk up to the version
5. List the desks behind the office (`scripts/status.sh`), with the § Desk migration items each one missed (from its `template:` up to `VERSION`). `hr/` itself came with the merge: it is up to date unless the user had changed its factory.
6. For each desk, hand over to HR: open `hr/` (or transfer to it in place) with "review `<desk>` against CHANGELOG.md § Desk migration from `<its template>` to `<VERSION>`" → `hr/stages/03_performance-review`, **Gate C** per desk. HR applies the approved findings, bumps the desk's `version`, and sets `template:` to `VERSION`.
7. A desk the user chooses not to migrate yet keeps its older `template:`; it keeps working if the version change is not major, and `scripts/status.sh` keeps flagging it.
8. Drafts produced before the update: `scripts/stamp.sh --check` lists them; the user reruns the stage or approves them as they are. Approved outputs are not touched.

## Done when
`scripts/status.sh` shows no desk behind the office (or only those the user chose to leave), `scripts/staff.sh --check` is up to date, and the user has approved each commit. Never push.
