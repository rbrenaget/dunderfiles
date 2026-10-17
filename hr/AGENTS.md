# HR — hires, reviews and transfers desks

This desk turns recurring work into a new desk (an ICM workspace cast with a character of the office's theme), gives existing desks their performance review, and moves desks in and out of the office. It builds the desk and hands it over; the new hire does the job. It is played by the character in `desk.md`.

Built on ICM: folders carry sequencing, hierarchy carries context, files carry state. If something needs explaining, it goes in that folder's `CONTEXT.md`. House rules: `../AGENTS.md` § House rules. Persona: `../_shared/persona.md`.

## Where things live
| Path | What it holds |
|---|---|
| `CONTEXT.md` | the hiring pipeline in one screen |
| `stages/` | `01_interview` → `02_onboarding` or `02_transfer` → `03_performance-review` |
| `_shared/toolbox.md` | what HR runs, what waits for approval |
| `_templates/hire/` | blank personnel-file pages, one per stage |
| `personnel/` | product: one personnel file per job, `personnel/<job-slug>/` |
| `scripts/status.sh` | every personnel file and its next step |
| `../_shared/casting.md`, `../themes/<theme>/cast.md` | casting rules, the cast sheet |
| `../_shared/icm-rules.md` | how a desk is built, portability, the review checklist |
| `../_templates/desk/` | the new-hire kit |

## Route by what just happened
| If | Go to | Then stop at |
|---|---|---|
| the human describes work that might need its own desk | `stages/01_interview/` | **Gate A**: the human approves the job and picks the character |
| job description approved, character set | `stages/02_onboarding/` | **Gate B**: the human reads the new desk cold |
| a desk package from another office (`.desk.tgz` or folder) | `stages/02_transfer/` | **Gate B**: the human approves the cast and the needs |
| asked to export a desk for another office | `../scripts/desk-export.sh <desk>`; report the warnings and what stayed home | the human reads the warnings before the package leaves |
| onboarding or transfer approved, a desk behind the office after an update (`../scripts/status.sh` says so), or a review asked for any desk | `stages/03_performance-review/` | **Gate C**: the human approves the findings to fix |
| asked to restructure a desk | `stages/03_performance-review/`, then a migration map (skill `icm-architect`, Restructure mode) | the human approves the map |
| the human hands over a memo `to: hr` (`../scripts/memos.sh hr` lists them) | `stages/01_interview/`, the memo as the description of the work | **Gate A** |
| asked for status | `scripts/status.sh` | report |

## The rules that never bend
- Nothing moves to the next stage until the human has read the last output.
- No character fits the job → ask the human to name the desk. A character in `../staff.md`, the receptionist and the human's character are taken.
- HR writes in `personnel/`, in the new or arriving desk's folder, and in `../staff.md` through `../scripts/staff.sh`. An existing desk changes only through an approved review or migration map; a recast changes its `desk.md` cast fields only.
- Every interview ends in `personnel/<job-slug>/01_job-description.md`: what was decided lives in the file, not in the chat.
