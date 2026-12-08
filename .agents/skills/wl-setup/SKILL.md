---
name: wl-setup
description: First-time setup of this worklog for the current user - MCP servers, read/write access, agent permissions, and personal preferences. Use when the user asks to set up, configure, or onboard this worklog, or when .mcp.json is missing.
disable-model-invocation: true
---
# Worklog setup

Ask, then write. Never assume the user wants the same access as anyone else.
Re-running is safe: read the current files first and show what will change.

## 1. Read current state

- `.mcp.json` (if missing, start from `.mcp.json.example`)
- `.claude/settings.local.json`
- the `wl-setup:preferences` block in `AGENTS.md`

## 2. Ask (one round, use AskUserQuestion when available)

1. Agents: Claude Code only, or also Antigravity (agy)?
2. MCP servers: Atlassian (Jira/Confluence), GitLab, both, or none? Ask for base URLs, username, Confluence spaces. Never ask for tokens.
3. Access per server:
   - Read-only (default).
   - Read + selected write tools. Ask which, e.g. `jira_add_worklog`, `jira_add_comment`. Check names against the server docs before writing them.
4. For each write tool: ask me every time (default), or allow without asking?
5. Read-only MCP tools: allow without asking (default), or ask every time?
6. Preferences (show the current value, Enter keeps it):
   - Timezone
   - Live systems: plan and guide only (default), or may run commands after my confirmation
   - Git: never commit (default), or commit when I ask
   - Any rule to add or drop

## 3. Write

- `.mcp.json` (git-ignored), from `.mcp.json.example`:
  - Atlassian read-only: `READ_ONLY_MODE=true`, `ENABLED_TOOLS` = read tools only.
  - Atlassian with writes: `READ_ONLY_MODE=false`, `ENABLED_TOOLS` = read tools + the chosen write tools only.
  - GitLab: keep `GITLAB_PERMISSION_MODE=readonly` unless writes were chosen; then use the value from the `@zereight/mcp-gitlab` docs.
- `.claude/settings.local.json` (git-ignored; may hold tokens, so never Read or print it): merge only `permissions` with a command that does not print the file, e.g. `jq` to a temp file then `mv`. If the merge fails, show the JSON snippet and let the user paste it.
  Read tools -> `permissions.allow` or `permissions.ask`; write tools -> `permissions.ask` or `permissions.allow`, per the answers.
  Tool names are `mcp__<server>__<tool>`.
- agy only: same servers in `.agents/plugins/mcp/mcp_config.json` (git-ignored), from `.mcp.json.example`; MCP permissions in `.gemini/antigravity-cli/settings.json`.
  Check the agy docs for per-tool approval before promising one; if unsure, tell the user agy may call enabled write tools without asking.
- `.claude/agents/wl-digest.md`: add every enabled write tool to `disallowedTools` (it must stay read-only).
- `.claude/agents/wl-digest.md` and `.gemini/antigravity-cli/settings.json` are tracked files. Tell the user the lines you added there are personal and must not be committed.
- `AGENTS.md`: replace only the lines between `wl-setup:preferences:start` and `end`.
- Timezone other than the default: tell the user to `export WL_TZ=<tz>` in their shell profile.

## 4. Finish

- Tokens: never ask for, read, or write them. Point the user to README "Tokens" (`.env` or an `env` block in `.claude/settings.local.json`, filled in by the user).
- Show a short diff summary of every file changed, and mark which files are tracked.
- Tell the user to restart the agent, then check `/mcp`.
- Do not commit.
