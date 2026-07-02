# Setup — step by step

Time: ~30 minutes. Prereqs: a Mac, [Obsidian](https://obsidian.md) (free), and [Claude](https://claude.com/claude-code) — the desktop app or CLI, on a Pro/Max plan or API billing (this is the only paid requirement).

## 1. Create the vault

```bash
mkdir -p ~/your-vault/{inbox,daily,projects,areas,wiki,raw}
touch ~/your-vault/tasks.md
```

Open `~/your-vault` in Obsidian as a vault. What each folder is for:

| Folder | Holds |
|---|---|
| `inbox/` | Raw captures — the only place anything enters the system |
| `daily/` | One note per day: journal entries, time-blocked events |
| `projects/` | One note per active project — state and context only, no tasks |
| `areas/` | Ongoing life areas (health, learning, recipes…) |
| `wiki/` | Ideas and concepts, linked with `[[wikilinks]]` |
| `raw/` | Source material (articles, transcripts) kept verbatim |
| `tasks.md` | Every actionable item, in Now / Next / Someday / Done sections |

## 2. Install the brain (CLAUDE.md)

Copy `CLAUDE.md.template` from this repo to your vault root as `CLAUDE.md` and fill in every `<placeholder>`. Claude Code auto-loads this file each session — it's how Claude knows your projects, your task tags, and the routing rules. **The quality of your filing is capped by the quality of this file.** Spend real time on it.

## 3. Install the manual command

Copy `.claude/commands/process-inbox.md` from this repo into your vault at the same path:

```bash
mkdir -p ~/your-vault/.claude/commands
cp .claude/commands/process-inbox.md ~/your-vault/.claude/commands/
```

Now open the vault folder in Claude Code and type `/process-inbox` — Claude files everything in the inbox and gives you a report.

## 4. Install quick capture

```bash
mkdir -p ~/your-vault/.scripts
cp scripts/quick-capture.sh ~/your-vault/.scripts/
chmod +x ~/your-vault/.scripts/quick-capture.sh
```

Then edit the `INBOX=` line at the top to point at your vault's `inbox/` folder. Test it:

```bash
echo "test thought" | ~/your-vault/.scripts/quick-capture.sh
```

A timestamped note should appear in `inbox/`.

## 5. The ⌃⌥B hotkey (capture from anywhere)

This is the piece that makes the system stick: a global hotkey that pops a capture box no matter what app you're in. Built entirely from free macOS parts.

1. Open the **Shortcuts** app → **New Shortcut**.
2. Add a **Run Shell Script** action:
   - Shell: `/bin/zsh`
   - Script: `~/your-vault/.scripts/quick-capture.sh --dialog`
   - Input: *(none needed — `--dialog` pops its own text box)*
3. Name it something like **Brain Dump**.
4. Open the shortcut's details panel (ⓘ) → **Add Keyboard Shortcut** → press **⌃⌥B** (Control-Option-B — "B for brain dump"; pick anything that doesn't collide with your apps).
5. First run will ask for permission to run shell scripts — allow it.

Now ⌃⌥B from anywhere → type or dictate → **Save** → note lands in `inbox/`.

**Dictation variant:** instead of `--dialog`, build the Shortcut as **Dictate Text → Run Shell Script** with "Pass input: as arguments to stdin" and script `~/your-vault/.scripts/quick-capture.sh`. Speak, done. Works with built-in macOS dictation (free) or a tool like Wispr Flow (paid, better accuracy) typing into the dialog.

## 6. The daily scheduled pass (optional but recommended)

Once you trust the manual command, automate it so the inbox is empty every morning:

1. In the Claude desktop app, ask Claude: *"Create a scheduled task that runs daily at 7am"* and give it the prompt from [scheduled-task-prompt.md](scheduled-task-prompt.md) (with your vault path filled in).
2. Click **Run now** once and approve the tool permissions it asks for — approvals are remembered, so future runs never stall on prompts.
3. Note: scheduled tasks run while the Claude app is open; if it was closed at fire time, the run happens on next launch.

Safety comes from the rules, not the schedule: the task may only delete inside `inbox/`, is additive everywhere else, and leaves anything ambiguous in place, flagged.

## 7. (Optional) Back the vault up to GitHub

```bash
cd ~/your-vault
git init && git add -A && git commit -m "vault: initial"
```

Push to a **private** repo — your vault is your life. Free on GitHub.

## Daily rhythm

- **All day:** ⌃⌥B whenever a thought hits. Don't organize, don't title, just dump.
- **7am (automatic):** the scheduled pass files yesterday's dumps.
- **Anytime:** `/process-inbox` if you want it filed right now, or just tell Claude "process my inbox."
