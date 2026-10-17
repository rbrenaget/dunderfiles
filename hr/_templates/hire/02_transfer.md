---
stage: 02_transfer
status: draft          # draft | approved
desk_version: {stamped}  # scripts/stamp.sh fills these three
office_version: {stamped}
model: {stamped}
job: {job-slug}
desk: ../{desk}/
from: "{the office it came from, its theme}"
character: ask         # this office's pick, set at Gate B; "ask" until the human names one
---

# Transfer — {desk}, {job}

## Arrived
- Package: `{path}`, unpacked to `../{desk}/` ({n} files)
- Interface: desk {n}, office {n} → {same | what must change}
- Cast there: {character} ({role}, {theme})

## Casting here
| Character | In their universe | Fit |
|---|---|---|
| {name} | {role} | {job fit, or "stretch: trait only"; "kept" when the theme is the same} |

## Needs
| Need | Here | Decision |
|---|---|---|
| {need from desk.md § Needs} | present / missing / to adapt | {provide, fallback, adapt: how} |

## Outside the interface (`desk-export.sh --check`)
- {file:line: reference → covered by § Needs | finding}

## Still open
- {…}
