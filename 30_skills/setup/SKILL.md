---
name: setup
description: First-time setup of this AI OS. The AI interviews the owner, fills 00_identity, adds their projects, connects their AI tools and makes the first backup. Use when profile.md says `status: not set up` or the owner says "setup".
---
# Setup — make this AI OS yours

You run this, not the owner. Be warm and short. Ask in the owner's language.
Ask 2–3 questions at a time, never a long form. "Skip" is always a fine answer.
Tell the owner at the start: this takes about 10 minutes, and everything stays in their own private folder.

## 1. Check the folder
- This folder should be at `~/Desktop/AI/ai-os`, with real projects in `~/Desktop/AI/projects/`.
  If it is somewhere else, offer to move it there (all paths in this OS assume that location).
  If the owner wants another location, replace `~/Desktop/AI/ai-os` with the real path in
  `80_adapters/global-boot.md`, `80_adapters/connect-new-ai.md` and `10_context/projects/_AGENTS_TEMPLATE.md`.
- If `CLAUDE.md` or `GEMINI.md` is not a shortcut to `AGENTS.md`, run `bash scripts/link-agents.sh`.

## 2. Interview
Ask, in this order:
1. Which language should I talk to you in?
2. Your name, and what do you do (role, field, years of experience)?
3. Where are you based? (optional)
4. Which tools do you use most for your work?
5. What are you working on right now? (1–3 projects or goals)
6. Your goals for the next 3 months?
7. How do you like to work? (e.g. deep work in the morning, short tasks, deadlines)
8. What matters to you in your work?
9. How should I talk to you? Short or detailed, formal or casual, anything I must never do?
10. Do you publish writing (posts, emails, scripts)? If yes, paste 2–3 real samples — I'll learn your voice.
11. Which AI tools do you use? (Claude Code, Codex, Gemini CLI, Cursor, ChatGPT/Claude/Gemini web chat…)

## 3. Write the files
- `00_identity/profile.md`: fill every section from the answers. Set `status: active` and `updated:` to today. Leave out anything they skipped — never invent.
- `00_identity/preferences.md`: set the language, adjust the defaults to their answers, add their "never" items. Set `updated:`.
- `00_identity/voice.md`: only if they gave samples. Pull 3–5 rules from the samples and paste the samples in.
- For each current project: create `10_context/projects/<name>.md` from `_TEMPLATE.md` and add a row to `10_context/INDEX.md`. Only the summary — no project files.
- Never write passwords, ID numbers, bank details or API keys. If they give one, don't save it and tell them why.

## 4. Connect their AI tools
For each tool from question 11 (see the table in `80_adapters/README.md`):
- Coding tools: show the text in `80_adapters/global-boot.md` and where it goes. On their yes, **append** it to that tool's global file (create the file if missing; never delete what is already there).
- Cursor and web chats: tell them where to paste it themselves (Cursor User Rules; web chats use `bash scripts/build-bundle.sh` and upload `dist/context.md`).
- Update the Status column in `80_adapters/README.md`.

## 5. Back up to GitHub
- Run `git remote -v`.
- Has a remote: write its URL in `profile.md` (**This AI OS on GitHub**). If `gh` is installed, check `gh repo view --json visibility`. If it is PUBLIC, stop and tell them to make it private first (GitHub → repo → Settings → Change visibility) — this folder is about them.
- No git or no remote: explain in one line why a private backup matters (it is their history and they can move to any computer). Offer to set it up: with `gh` (`gh repo create ai-os --private --source . --push`) or with GitHub Desktop (Add existing repository → Publish, "Keep this code private" ticked). Do it only on their yes.

## 6. Finish
1. In `AGENTS.md`, set `Last reviewed` and `Last slimmed` to today.
2. Add one line to `20_memory/decisions.md`: `<today> | ai-os | Started my AI OS | My context stays mine when models change.`
3. Add the first line to `60_inbox/session-log.md`: `<today> | <model> | Setup: identity, projects, tools connected | <anything skipped>`
4. Commit and push: `git add -A && git commit -m "<today> setup" && git push` (skip push if there is no remote).
5. Prove it works: answer "Who am I and how should you talk to me?" using only the files.
6. Tell them, in 4 short lines, how to use it from now on:
   - Start: just open any folder and work — the AI loads your OS by itself (proof line on top).
   - End: say "done" — the AI saves the session and backs up.
   - New work: say "new project <name>".
   - Once a week: say "weekly review".
