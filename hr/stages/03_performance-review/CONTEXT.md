# 03_performance-review — walk the desk cold

One job: walk a desk as a cold agent and audit it against the ICM rules, ending in findings the human approves. Reviews a new hire after 02, a desk behind the office's version after an update, or any existing desk on request.

## Inputs
- Working: the desk's factory: `../<desk>/desk.md`, `AGENTS.md`, `CONTEXT.md`, `stages/*/CONTEXT.md`, `_shared/`, `_templates/`, `scripts/`
- Working (new hire or transfer): `personnel/<job-slug>/01_job-description.md` or `02_transfer.md`, and `02_onboarding.md`
- Reference: `../_shared/icm-rules.md` § Review checklist
- Reference (desk behind the office): `../CHANGELOG.md` § Desk migration, only the versions after the desk's `template:` up to `../VERSION`
- Reference: `../_shared/persona.md`
- Reference: skill `icm-architect`, when installed: "The walk test"

Do NOT load: the desk's product folders beyond listing them, other desks.

## Process
1. Walk test: start at `../<desk>/AGENTS.md`, route one realistic request to its stage, open the contract and its inputs. Record each read with an estimated token count.
2. Run every row of the review checklist; each row ends in pass or fail with the `file:line` that decided it. Portable: `grep -rn "<character>" ../<desk>` hits `desk.md` only, and `../scripts/desk-export.sh --check <desk>` is covered by § Needs.
3. Run `../<desk>/scripts/status.sh` and compare it with what the product folders hold.
4. Desk behind the office: each § Desk migration item becomes a finding (or "already done", with the `file:line`).
5. Sort the findings into blocking, should fix, nice to have, each with the file to edit and the edit.
6. Copy `_templates/hire/03_review.md` to `personnel/<job-slug>/03_review-<YYYY-MM-DD>.md`, fill it, and stamp it (`../scripts/stamp.sh <page> --model <your model id>`). An existing desk without a personnel file gets one now, named after its job.

## Outputs
- `personnel/<job-slug>/03_review-<YYYY-MM-DD>.md` (`status: draft`, `verdict: ready | fix-first`, stamped)

## Human check — Gate C
Strike the findings you reject and set `status: approved`; HR then applies the rest (moves through a migration map), bumps `version` in the desk's `desk.md` when its factory changed, and sets `template:` to `../VERSION` once every § Desk migration item is applied. A new hire is hired once its first real unit reaches its first gate cleanly.
