# Second Brain Starter

A Claude-powered second brain built on **Obsidian** + **Claude Code**, designed around one idea:

> **Capture should be instant and thoughtless. Filing should be automatic.**

You dump thoughts into an `inbox/` — by hotkey, dictation, or just dropping a note in — and Claude routes everything to the right place: tasks to your task list, ideas to your wiki, journal entries to your daily note. You never file anything by hand.

## How it works

```
you (hotkey / dictation / any note)
        │
        ▼
   inbox/  ◄── the ONLY place anything gets captured
        │
        ▼
  Claude processes it        ← manually (/process-inbox) or on a daily schedule
        │
        ├── tasks        → tasks.md
        ├── project news → projects/
        ├── ideas        → wiki/
        ├── sources      → raw/ (+ summary in wiki/)
        └── events/journal → daily/
```

Three design decisions make this safe to automate:

1. **Additive-only.** Claude may *create* and *append* anywhere, but only ever *deletes* inside `inbox/` (the original note, once filed). Your source material can't be damaged by a bad run.
2. **One task file.** `tasks.md` is the single source of truth for everything actionable. Project notes hold context only — no scattered checkboxes.
3. **Flag, don't guess.** Anything ambiguous stays in the inbox and gets flagged in the run report.

## What's in this repo

| File | What it is |
|---|---|
| `CLAUDE.md.template` | The vault's "operating system" — who you are, your goals, and the inbox routing rules Claude follows. Fill in the placeholders. |
| `.claude/commands/process-inbox.md` | The `/process-inbox` slash command for manual runs. |
| `scripts/quick-capture.sh` | Shell script that turns text (stdin or a popup dialog) into a timestamped inbox note. |
| `docs/setup.md` | Full step-by-step setup, including the ⌃⌥B hotkey capture and the daily scheduled run. |
| `docs/scheduled-task-prompt.md` | The exact prompt to give Claude's scheduler for the daily inbox pass. |

## Quick start

1. **Create the vault.** Make a folder with `inbox/`, `daily/`, `projects/`, `areas/`, `wiki/`, `raw/`, and an empty `tasks.md`. Open it as a vault in Obsidian.
2. **Add the brain.** Copy `CLAUDE.md.template` to the vault root as `CLAUDE.md` and fill in the placeholders (who you are, your projects, your task tags).
3. **Add the command.** Copy `.claude/commands/process-inbox.md` into the vault at the same path.
4. **Add capture.** Copy `scripts/quick-capture.sh` into the vault as `.scripts/quick-capture.sh`, set your vault path inside it, and `chmod +x` it. Wire it to a hotkey (see [docs/setup.md](docs/setup.md) — this is the ⌃⌥B piece).
5. **Use it.** Open the vault folder in Claude Code. Dump thoughts all day; run `/process-inbox` whenever — or set up the daily scheduled pass ([docs/setup.md](docs/setup.md), step 6) and never think about it.

## Free vs. paid — what this actually costs

| Piece | Free option | Paid option | Verdict |
|---|---|---|---|
| **Obsidian** | Free for personal use, full-featured | Sync add-on (~$4–8/mo) for multi-device sync | Free is fine; use iCloud/Drive folder sync or git instead of Sync |
| **Claude** | — | Claude Pro (~$20/mo) or Max; or API pay-as-you-go via Claude Code | **This is the one real cost.** The whole system runs on Claude Code, which needs a paid plan or API credits |
| **Scheduled daily run** | Included in your Claude plan usage (runs in the desktop app) | — | No extra cost beyond your plan |
| **macOS Shortcuts** (hotkey capture) | Built into macOS | — | Free |
| **Dictation** | Built-in macOS dictation | Wispr Flow (free tier is word-limited; Pro ~$12–15/mo) for much better dictation | Start free; upgrade only if you dictate a lot |
| **GitHub** (backup/versioning) | Free private repos | — | Free |

**Bottom line:** ~$20/mo (Claude) is the floor. Everything else can be free.

## The capture piece (⌃⌥B)

The biggest failure mode of any second brain is friction at capture time. This repo's answer: a **global hotkey** (I use **Control-Option-B**, B for "brain dump") that pops a text box from anywhere on your Mac — mid-email, mid-browse, mid-anything. Type or dictate, hit Save, and a timestamped note lands in `inbox/`. Claude deals with it later.

It's built from free parts: `quick-capture.sh` + a macOS Shortcut with a keyboard shortcut assigned. Full wiring instructions in [docs/setup.md](docs/setup.md).

## Roadmap ideas

- Auto-create Google Calendar events / Google Tasks from inbox items
- Mobile capture (iOS Shortcut → synced inbox folder)
- Permission-enforced (not prompt-enforced) additive-only guarantees

## License

MIT — see [LICENSE](LICENSE).
