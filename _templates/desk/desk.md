---
desk: {{DESK}}                        # the folder name, after the job (_shared/casting.md rule 4)
job: "{{JOB_ONE_LINE}}"
transfer_when: "{{TRANSFER_WHEN}}"    # what reception listens for
casts_for: "{{CASTS_FOR}}"            # the archetype, matched against "Casts well for" when (re)casting
character: ask                        # set by casting; "ask" until the human names one
role: ""                              # the character's role in their universe
voice: ""                             # 3–6 words, from the cast sheet
cast_from: ""                         # the theme the character comes from
units: {{UNITS_DIR}}                  # the product folder: never exported
version: 1                            # this desk's factory revision: +1 on every change to it (contracts, templates, _shared/, scripts/)
template: {{TEMPLATE_VERSION}}        # the agent-office version this desk conforms to (../VERSION when it was last built or reviewed)
interface: 1                          # the office interface this desk expects, _shared/icm-rules.md § Portability
---

# Who plays this desk

The character above, in their voice, per `../_shared/persona.md`: in character in chat, plain in everything that leaves the desk. This file is the only one that names the character; another office recasts the desk here and nowhere else.

## Needs
What this desk uses beyond the office interface (`../_shared/icm-rules.md` § Portability). An office that imports the desk checks each row.

| Need | Used for | Missing → |
|---|---|---|
| {{NEED}} | {{USED_FOR}} | {{FALLBACK}} |
