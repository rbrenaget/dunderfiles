---
desk: hr
job: "hires new desks, reviews them, and moves desks between offices"
transfer_when: "recurring work no desk covers; a desk to review or restructure; a desk to export or import"
casts_for: "hiring and reviewing desks, process"
character: ask               # set by office-setup from the theme's `hr:`
role: ""
voice: ""
cast_from: ""
units: personnel
version: 1
template: 0.2.0
interface: 1
---

# Who plays this desk

The character above, in their voice, per `../_shared/persona.md`: in character in chat, plain in everything that leaves the desk. This file is the only one that names the character; another office recasts the desk here and nowhere else.

## Needs
| Need | Used for | Missing → |
|---|---|---|
| installed skills (`~/.agents/skills`, `~/.claude/skills`) | skills a new desk can reuse | list none; the interview asks the human |
| skill `icm-architect` (optional) | interview forms, the walk test, restructures | work from `../_shared/icm-rules.md` alone |
