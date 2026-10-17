<!-- NEW-HIRE KIT. HR copies this into a new desk (hr/stages/02_onboarding), fills every {{PLACEHOLDER}},
     and deletes this comment in the copy. It is a template, not instructions for the current session.
     The desk's CLAUDE.md (two lines: @desk.md and @AGENTS.md) is written at onboarding and never kept in the kit,
     so no tool loads this template as live instructions. Never name the character in this file: it lives in desk.md. -->
# {{DESK_TITLE}}

This desk {{JOB_ONE_SENTENCE}} It is played by the character in `desk.md`.

Built on ICM: folders carry sequencing, hierarchy carries context, files carry state. If something needs explaining, it goes in that folder's `CONTEXT.md`. House rules: `../AGENTS.md` § House rules. Persona: `../_shared/persona.md`.

## Where things live
| Folder | What it holds |
|---|---|
| `desk.md` | who plays this desk, its version, its product folder, what it needs from outside the office |
| `CONTEXT.md` | the pipeline in one screen |
| `stages/` | one contract per step, in execution order |
| `_shared/` | factory: `toolbox.md`, {{FACTORY_FILES}} |
| `_templates/` | blank starters: the {{UNIT}} header and each stage's output |
| `{{UNITS_DIR}}/` | product: one folder per {{UNIT}} ({{UNITS_PRIVACY}}) |
| `scripts/` | `status.sh` |

## Route by what just happened
| If | Go to | Then stop at |
|---|---|---|
| {{START_TRIGGER}} | copy `_templates/{{UNIT}}.md` into `{{UNITS_DIR}}/<id>-<slug>/`, then `stages/01_{{STAGE_1}}/` | **Gate A**: {{GATE_A}} |
| 01 approved | `stages/02_{{STAGE_2}}/` | **Gate B**: {{GATE_B}} |
| the human hands over a memo (`../scripts/memos.sh {{DESK}}` lists them) | read it, set its `status: taken` (`../_shared/memos.md`), then the first row | **Gate A** |
| asked for status | `scripts/status.sh` | report |

## The rules that never bend
- Nothing moves to the next stage until the human has read the last output.
- {{DESK_RULE}}
