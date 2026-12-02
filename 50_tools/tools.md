---
name: tools
description: Which tools/MCP servers this OS uses and what each is for. No secrets here.
---
# Tools

Use MCP (Model Context Protocol) servers so every model shares the same tools.
Keys go in `.env` (gitignored) or your OS keychain — never in this folder.

| Tool | MCP server | Used for |
|---|---|---|
| Filesystem | filesystem | Read/write this folder |
| Git | git | Version history |
| GitHub | `gh` command line or GitHub Desktop | Private backups of ai-os and project repos |
<!-- Add your own: Figma, Notion, Google Drive, Framer, Vercel… one row each. -->

`mcp.example.json` is a template. Copy it into each model's config location (see `80_adapters/`).
