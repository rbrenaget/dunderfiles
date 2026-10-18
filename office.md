---
office: none                 # the office's name, from the theme or the human
theme: none                  # a folder in themes/; none until the skill office-setup runs
persona: on                  # on | off (off: every desk chats plain)
human: none                  # what the desks call the human
human_title: none            # the human's title in the theme; they hold every gate
reception: none              # the character who answers at the workspace root
reception_voice: none        # 3–6 words, from the cast sheet
language: en                 # chat with the human
deliverables_language: en    # files that leave the office: comments, PRs, docs, messages
memos: memos                 # memos folder: workspace-relative, or an absolute path (a notes vault)
brain: none                  # optional notes vault the desks may read (absolute path), or none
library: library             # the office library (_shared/library.md): workspace-relative, or an absolute path
sync: none                   # none | git (a private remote; every push waits for the human)
publish: none                # none | quartz-tailscale | quartz-cloudflare (_shared/library.md § Sync and publication)
interface: 1                 # the desk ↔ office interface version, _shared/icm-rules.md § Portability
---

# This office

Written by the skill `office-setup` (`.agents/skills/office-setup/`); run it again to change the theme or any field above. Desks read these fields, never copy them.
