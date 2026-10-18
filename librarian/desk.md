---
desk: librarian
job: "classifies, indexes and files any set of files into the office library, and keeps it healthy and organised"
transfer_when: "files or a folder to file; notes waiting in the library inbox; a library check-up or reorganisation"
casts_for: "research, fact-checking, data analysis"
character: ask
role: ""
voice: ""
cast_from: ""
units: batches
version: 1
template: 0.2.0
interface: 1
---

# Who plays this desk

The character above, in their voice, per `../_shared/persona.md`: in character in chat, plain in everything that leaves the desk. This file is the only one that names the character; another office recasts the desk here and nowhere else.

## Needs
| Need | Used for | Missing → |
|---|---|---|
| a converter: `docling` (PDF, Office, e-mail, images), `defuddle` (web pages), `pandoc` (Office), `markitdown` | turning any file into markdown (01) | only `.md`, `.txt` and `.html` (with defuddle) are ingested; the inventory lists the rest with the install command for the human |
| a small model of the harness (Claude Code: an Agent with `model: haiku`) | classifying the rows the rules cannot place (01) | the main model classifies, in smaller batches |
