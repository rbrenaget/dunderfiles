# {{DESK_TITLE}} — the pipeline

The flow in one line: {{FLOW_ONE_LINE}}

| Stage | Job | Reads | Writes (in `{{UNITS_DIR}}/<id>/`) | Human gate |
|---|---|---|---|---|
| `01_{{STAGE_1}}` | {{STAGE_1_JOB}} | {{STAGE_1_READS}} | `01_{{ARTIFACT_1}}.md` | **A**: {{GATE_A}} |
| `02_{{STAGE_2}}` | {{STAGE_2_JOB}} | 01 + {{STAGE_2_READS}} | `02_{{ARTIFACT_2}}.md` | **B**: {{GATE_B}} |

```
{{UNITS_DIR}}/<id>-<slug>/
├─ {{UNIT}}.md              frontmatter: what identifies this {{UNIT}}, its outcome
└─ 01_{{ARTIFACT_1}}.md  02_{{ARTIFACT_2}}.md …   one file per stage, `status:` in frontmatter
```

Factory (stable): `_shared/`, `_templates/`. Product (per {{UNIT}}): `{{UNITS_DIR}}/<id>-<slug>/`.

Status is whatever exists: a stage is done when its file exists with `status: approved`. `scripts/status.sh` reads exactly that.
