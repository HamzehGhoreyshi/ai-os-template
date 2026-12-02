# New project setup
Moved out of AGENTS.md to keep it short.

## New project (when the owner says "new project <name>")
1. Create `../projects/<name>/` (or `../projects/experiments/<name>/` if they call it an experiment).
2. Copy `10_context/projects/_AGENTS_TEMPLATE.md` into it as `AGENTS.md`, keep `First read ~/Desktop/AI/ai-os/AGENTS.md` at its top, and fill it in.
3. Create `10_context/projects/<name>.md` from `_TEMPLATE.md` and add one row to `10_context/INDEX.md`.
4. In the project folder, create shortcuts so every tool finds AGENTS.md: `ln -s AGENTS.md CLAUDE.md && ln -s AGENTS.md GEMINI.md`
   (Windows: instead create `CLAUDE.md` and `GEMINI.md` that each contain one line: `@AGENTS.md`.)
5. Run `git init` in the project folder. If the owner wants a GitHub backup, create a **private** repo for it.
Do this yourself. Do not ask the owner to do any of it.
