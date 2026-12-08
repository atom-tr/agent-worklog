@AGENTS.md

# Claude Code adapter

AGENTS.md is shared with Antigravity (agy). These notes override the agy-specific parts for Claude Code.

- Subagents: `wl-lookup` and `wl-digest` live in `.claude/agents/` and load automatically. Skip the `define_subagent` bootstrap step. Spawn them with the Agent tool (`subagent_type: wl-lookup` / `wl-digest`).
- Skills: `.claude/skills` is a symlink to `.agents/skills` (skills `wl`, `wl-setup`).
- MCP: servers come from `.mcp.json` (created by `/wl-setup` from `.mcp.json.example`). Personal permissions live in `.claude/settings.local.json`.
- When `.agents/agents/*.md` changes, copy the prompt body into `.claude/agents/*.md`. Keep the Claude frontmatter, which uses a different format.
