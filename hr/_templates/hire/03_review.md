---
stage: 03_performance-review
status: draft          # draft | approved
desk_version: {stamped}  # scripts/stamp.sh fills these three
office_version: {stamped}
model: {stamped}
desk: ../{desk}/
date: {YYYY-MM-DD}
verdict: fix-first     # ready | fix-first
---

# Performance review — {Character}, {date}

## Walk test
Request walked: "{a realistic request}"

| Read | File | ~Tokens |
|---|---|---|
| 1 | `AGENTS.md` | |
| 2 | `stages/…/CONTEXT.md` | |

Stage reached in {n} reads after `AGENTS.md`; total load ≈ {n} tokens.

## Checklist
| Check | Result | Decided by (`file:line`) |
|---|---|---|
| {one row per check in ../_shared/icm-rules.md § Review checklist} | | |

## Findings
### Blocking
- {file}: {edit}

### Should fix
- {file}: {edit}

### Nice to have
- {file}: {edit}
