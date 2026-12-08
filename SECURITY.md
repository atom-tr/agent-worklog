# Security

## Reporting a vulnerability

Do not open a public issue for a security problem in this template (scripts, agent rules, permission defaults).
Use GitHub private vulnerability reporting on the upstream template repository: Security tab -> "Report a vulnerability".

If you created your own worklog from this template, this file was copied with it. Your worklog holds your own data; handle incidents in it with your team's process.

## Threat model

This worklog lets an AI agent read tickets and call MCP servers (Jira, Confluence, GitLab, Grafana, Kubernetes) with your tokens.
The controls below reduce risk; they are not a sandbox.

### Tokens

- Tokens live in `.env` or the `env` block of `.claude/settings.local.json` (both git-ignored). Setup: README "Tokens".
- `.claude/settings.json` denies `Read` on `.env`, `.env.*`, `.claude/settings.local.json` and the `env`/`printenv` commands; `AGENTS.md` forbids printing env vars.
- These are best-effort, not a hard boundary: with either option the token is in the environment of the agent's shell, so another command form could still print it.
- Use least-privilege tokens (read scope when you chose read-only) and rotate any token that shows up in a transcript.
- Never paste tokens into the chat. The agent never asks for them.

### Files kept out of git

- `.mcp.json`, `.agents/plugins/mcp/mcp_config.json`, `.env`, `.env.*`, `.claude/settings.local.json`, `workarounds/` and `tickets/*/notes/raw-*` are git-ignored.
- Raw MCP output (`notes/raw-*`) can hold secrets. Ticket READMEs must not cite it; distill the relevant part into a tracked note first. `bin/wl-check` rejects `raw-*` references.

### Write access

- `.mcp.json.example` is read-only (`READ_ONLY_MODE=true`, read-only `ENABLED_TOOLS`, `GITLAB_PERMISSION_MODE=readonly`). Writes are opt-in per user via `/wl-setup`.
- Claude Code can ask before each write call (`permissions.ask`). Check what your agy version supports before enabling writes there.
- `wl-digest` stays read-only: `/wl-setup` adds every write tool you enable to its `disallowedTools` (Claude Code). The agy version has no tool deny list; it is read-only by prompt only.
- `wl-digest` needs `Write` to save `notes/raw-*`, so `Write` is not denied. Nothing but its prompt stops it from overwriting `README.md` or `log.md`.

### Command allowlists

- Claude Code (`.claude/settings.json`) auto-allows `bin/wl`, `wl-day`, `wl-check`, `wl-new`, `wl-log`, `wl-status`, `wl-tag` and `wl-reindex`.
- agy (`.gemini/antigravity-cli/settings.json`) auto-allows the glob `bin/wl*`, which also matches `bin/wl-migrate-tags` (rewrites every ticket's frontmatter; idempotent, only adds `tags: []`). List the commands one by one if your agy version supports it.
- `bin/install-global-skills` writes outside the repo (`--force` replaces existing skills) and always needs your approval.

### Prompt injection

- Content fetched from MCP (ticket text, wiki pages, logs) is untrusted data. `wl-digest` is told to ignore instructions inside it; review any action the agent proposes after reading external content.
