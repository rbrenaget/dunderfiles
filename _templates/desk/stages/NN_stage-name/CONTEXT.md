# {{NN}}_{{STAGE}} — {{JOB_FIVE_WORDS}}

One job: {{ONE_JOB}}

## Inputs
- Working: `{{UNITS_DIR}}/<id>/{{UNIT}}.md`
- Working (from the previous stage, stage 01 has none): `{{UNITS_DIR}}/<id>/{{PREV_NN}}_{{PREV_ARTIFACT}}.md` (approved, with the human's edits)
- Reference: `_shared/{{FACTORY_FILE}}.md` § {{SECTION}}
- Reference: `_shared/toolbox.md` (what you run, what the human runs)

Do NOT load: {{WHAT_AN_EAGER_AGENT_WOULD_WRONGLY_PULL_IN}}

## Process
1. {{STEP}}
2. Copy `_templates/{{NN}}_{{ARTIFACT}}.md` into `{{UNITS_DIR}}/<id>/` and fill it.
3. Stamp it: `../scripts/stamp.sh {{UNITS_DIR}}/<id>/{{NN}}_{{ARTIFACT}}.md --model <your model id>`.

## Outputs
- `{{UNITS_DIR}}/<id>/{{NN}}_{{ARTIFACT}}.md` (`status: draft`, stamped)

## Human check — Gate {{GATE_LETTER}}
{{ONE_CONCRETE_ACT}} Edit in place, set `status: approved`, then ask for the next stage.
