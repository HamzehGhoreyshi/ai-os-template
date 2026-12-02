# Adapters — the ONLY model-specific folder

Rule: if a file mentions a specific model or vendor, it lives here. Nowhere else.
Adding a model = add one file. Removing a model = delete one file.

To connect a new tool, use `connect-new-ai.md`.

| Tool | Global file (works in every folder) | In a project folder it reads | Status |
|---|---|---|---|
| Claude Code (CLI + desktop Code tab) | `~/.claude/CLAUDE.md` | `CLAUDE.md` → shortcut to `AGENTS.md` | Not set up |
| OpenAI Codex | `~/.codex/AGENTS.md` | `AGENTS.md` | Not set up |
| Gemini CLI / Antigravity | `~/.gemini/GEMINI.md` | `GEMINI.md` → shortcut to `AGENTS.md` | Not set up |
| Cursor | Settings → Rules → User Rules (paste the global text) | `AGENTS.md` | Paste it yourself once |
| Claude / ChatGPT / Gemini web chat | Custom instructions or project knowledge | Can't open folders — upload `dist/context.md` | Manual |
| Local (Ollama, LM Studio) | System prompt = `dist/context.md` | — | Manual |

The global text is in `global-boot.md`. Every new project also gets the `CLAUDE.md` and `GEMINI.md` shortcuts (`NEW_PROJECT.md`, step 4).

## How to check it worked
Every AI's first reply in a work session must start with the proof line:
`✓ AI OS loaded · last session: <date> — <what was done>`
- It matches the last line of `60_inbox/session-log.md` → it really read the AI OS.
- No line, or a wrong date → it didn't. Say: "Read ~/Desktop/AI/ai-os/AGENTS.md first."
- A web chat without the bundle can't produce the line — that's expected.

## Per-model notes file template
```
# <model>
- Added: YYYY-MM-DD
- Eval score: x/5 (see 90_evals)
- Good at:
- Bad at:
- Config location for MCP:
- Quirks / extra instructions:
```
