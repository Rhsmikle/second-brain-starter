---
description: Process every note in inbox/ per the routing rules in CLAUDE.md
---

Process the inbox now. Follow the "Inbox processing rules" in CLAUDE.md exactly. In short:

1. List every note in `inbox/` (skip `README.md`).
2. For each note, route its contents by type:
   - tasks → `tasks.md` (tag by project, stamp _(captured YYYY-MM-DD)_, file under Now/Next/Someday)
   - project updates → the matching note in `projects/`
   - ideas/concepts → `wiki/`
   - sources → `raw/` plus a summary note in `wiki/`
   - time-blocked events & journal items → today's `daily/` note
3. Add `[[wikilinks]]` for people, projects, and concepts. Watch for the dictation garbles listed in CLAUDE.md's "Known people & names."
4. Delete each inbox note once it's fully processed (this deletion is pre-approved standing behavior; everything outside `inbox/` stays additive — never edit or delete existing content elsewhere without asking).
5. If a note is ambiguous, leave it in the inbox and flag it instead of guessing.

Finish with a short report: what was filed where, what was deleted, and anything left flagged.
