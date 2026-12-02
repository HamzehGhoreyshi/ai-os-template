# AGENTS.md — Boot file for any AI model

You are working inside the owner's personal AI OS. The owner's name is in `00_identity/profile.md`.
This folder is the source of truth. You are a replaceable worker. The files are permanent. Follow these rules.

## First run
If `00_identity/profile.md` still says `status: not set up`, or the owner says "setup", run `30_skills/setup/SKILL.md` before anything else.

## Operating mode

- **Every chat and task:** load this AI OS first — read `00_identity/profile.md` and `00_identity/preferences.md`. If this local folder isn't available, load it from the owner's GitHub repo (link in `profile.md`) instead.
- **Regular chats** (questions and quick help): load the OS as above and follow it. Do not run the full session routine, log the chat, or back up.
- **Work sessions** (building, writing, working on a project, or when the owner says "work mode"): read this file and follow the complete session start and end routines below.

## 0. Work-session routine — do this automatically, the owner will not remind you

### Session start
1. Sync from GitHub first (`git pull --rebase` in ai-os), then read `00_identity/profile.md` and `00_identity/preferences.md`.
2. Read the last 10 lines of `60_inbox/session-log.md` to see what happened recently.
3. If there are files named `*_proposal_*` in `60_inbox/` older than 7 days, remind the owner once: "You have N suggestions waiting — want a weekly review?"
   Also remind once if `Last reviewed` (bottom of this file) is over 3 weeks old or `wc -w AGENTS.md` is over 1,000: "AGENTS.md needs a review — want me to trim it?"
   Also remind once if `Last slimmed` (bottom) is over 1 month old: "Monthly ai-os cleanup due — run it now?" On yes: trim fat project pages (history → `10_context/projects/archive/`), cut duplicate loads, keep media out of git, `git gc`; then update the date.
4. Start your FIRST reply with this proof line, filled from the files you just read:
   `✓ AI OS loaded · last session: <date> — <what was done, from the last session-log line>`
   (If the log has no entries yet: `✓ AI OS loaded · last session: none yet`.)
   If you could not read the files, say `✗ AI OS not loaded` and why. Never write the proof line without reading.
5. Then ask nothing else — start on the task.

### New project (when the owner says "new project <name>")
Follow `10_context/projects/NEW_PROJECT.md` yourself. Do not ask the owner to do any of it.

### Session end (when the owner says "done", "end", "bye" or "save")
1. If you worked on a project, update its page in `10_context/projects/` directly: current state, decisions, next actions.
2. Append one line to `60_inbox/session-log.md`: `YYYY-MM-DD | <model name> | what was done | open items`
3. Only for changes to `00_identity/` or `20_memory/`: write a proposal in `60_inbox/YYYY-MM-DD_proposal_<topic>.md`.
4. Back up: `git add -A && git commit -m "<date> <short summary>" && git pull --rebase && git push` (in ai-os and in the project repo).
   If the push fails, retry it yourself (a few times). Never hand the owner the command; only tell them if it still fails, and retry next session.
5. Tell the owner in 2–3 lines what you saved.

## 1. Load order (progressive — do NOT read everything)
1. Always read: `00_identity/profile.md`, `00_identity/preferences.md`
2. If the task involves writing as the owner: `00_identity/voice.md`
3. Only the project you are working on: `10_context/projects/<project>.md`. Never read other project pages.
4. If a skill matches the task: `30_skills/<skill>/SKILL.md` (read the `description` lines in `30_skills/INDEX.md` first)
5. Only search `20_memory/` and `40_knowledge/` when the task needs history or reference.

## 2. Write rules
- You may write freely to: `10_context/`, `60_inbox/`, `70_outputs/`.
- `00_identity/`, `20_memory/`, `30_skills/`: never edit directly — write a proposal in `60_inbox/`. Only exception: the setup skill, with the owner's own answers.
- Finished work goes to `70_outputs/YYYY-MM-DD_<short-name>.<ext>`.
- Never write secrets, API keys, passwords, or ID numbers anywhere in this folder.

## 3. Behaviour
Follow `00_identity/preferences.md`. On top of it:
- No intro, no recap. Full sentences in plain language — short, not broken.
- If context is missing, ask one precise question instead of guessing.

## 4. Projects live outside this folder
- Real projects: `../projects/<name>/` — each is its own git repo with its own AGENTS.md.
- Experiments: `../projects/experiments/<name>/`
- This folder holds only a one-page summary per project in `10_context/projects/`.
- Never copy project files into ai-os. Never create a repo inside another repo.

## 5. Map (each folder also has a README.md explaining it)
| Folder | Purpose | Changes |
|---|---|---|
| 00_identity | Who the owner is, voice, preferences | Rarely |
| 10_context | Active projects, people | Weekly |
| 20_memory | Decisions, lessons, journal | Append-only |
| 30_skills | Reusable procedures (SKILL.md format) | When a workflow repeats 3x |
| 40_knowledge | Reference material, notes, sources | Anytime |
| 50_tools | MCP / tool configs (no secrets) | Rarely |
| 60_inbox | AI write zone, proposals, session log | Every session |
| 70_outputs | Deliverables | Every session |
| 80_adapters | Model-specific glue | When a model is added/removed |
| 90_evals | Tests to check a new model | When switching models |

## 6. Keep this file short
Read every work session, so every line costs tokens. Add a rule only if it applies to every session; otherwise use a project page, skill or folder README. Over ~1,000 words: move a section to its own file and leave a one-line pointer.

Last reviewed: YYYY-MM-DD
Last slimmed: YYYY-MM-DD
