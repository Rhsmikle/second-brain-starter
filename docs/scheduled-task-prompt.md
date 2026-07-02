# Scheduled task prompt — daily inbox pass

Give this prompt to Claude when creating the scheduled task (see [setup.md](setup.md), step 6). Replace `<VAULT>` with your vault's absolute path.

---

Process the inbox of the second-brain Obsidian vault at `<VAULT>`.

First read `<VAULT>/CLAUDE.md` and follow its "Inbox processing rules" exactly. In summary:

1. List every note in `inbox/` (skip `README.md`). If the inbox is empty, stop — report "inbox empty" and do nothing else.
2. For each note, route its contents by type:
   - Tasks → append to `tasks.md` under the right section (Now / Next / Someday), tagged by project, stamped _(captured YYYY-MM-DD)_.
   - Project updates → the matching note in `projects/`.
   - Ideas/concepts → `wiki/`.
   - Sources → `raw/`, plus a summary note in `wiki/`.
   - Time-blocked events & journal items → today's note in `daily/` (create it if missing).
3. Add `[[wikilinks]]` for people, projects, and concepts. Watch for the dictation garbles listed in CLAUDE.md's "Known people & names."
4. Delete each inbox note once fully processed — this deletion inside `inbox/` is pre-approved standing behavior. Everything OUTSIDE `inbox/` is strictly additive: never edit or delete existing content elsewhere; only append or create new files.
5. If a note is ambiguous, leave it in the inbox untouched and flag it in the report instead of guessing.

Finish with a short report: what was filed where, what was deleted, and anything left flagged in the inbox.
