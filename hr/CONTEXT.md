# HR — the hiring pipeline

The flow in one line: find out what the job really is, cast it, build the desk (or receive it from another office), walk it cold.

A hire is one personnel file, `personnel/<job-slug>/`, keyed by the job (a character can be recast, the job stays). A transfer opens one at `02_transfer`; a review of an existing desk opens one at stage 03.

| Stage | Job | Reads | Writes | Human gate |
|---|---|---|---|---|
| `01_interview` | job description and casting | the human, staff table, cast sheet | `01_job-description.md` | **A**: approve the job, pick the character |
| `02_onboarding` | stamp the kit, write the desk | 01, `../_templates/desk/`, `../_shared/icm-rules.md` | `../<desk>/`, `../staff.md`, `02_onboarding.md` | **B**: read the new desk cold |
| `02_transfer` | unpack, recast, check needs | the package, its `desk.md`, cast sheet | `../<desk>/`, `../staff.md`, `02_transfer.md` | **B**: approve the cast and the needs |
| `03_performance-review` | walk test, rules checklist, desk migration | the desk's factory (never its product), `../_shared/icm-rules.md`, `../CHANGELOG.md` | `03_review-<date>.md` | **C**: approve the fixes; the desk's first real unit reaches its first gate |

`02_onboarding` and `02_transfer` are alternative routes to the same step: a personnel file holds one or the other.

```
personnel/<job-slug>/        e.g. personnel/backend-user-support/
├─ 01_job-description.md     the interview, decided: unit, stages, gates, factory, toolbox, casting
├─ 02_onboarding.md          what was created, decisions, what is still open
│  or 02_transfer.md         where the desk came from, the recast, its needs here
└─ 03_review-<date>.md       one per review
```

Factory (stable): `../_shared/`, `../_templates/desk/`, `_templates/hire/`, `_shared/toolbox.md`.
Product: `personnel/`, and the desks HR builds or receives.

Status is whatever exists: `scripts/status.sh` reads the `status:` of the last page in each personnel file.
