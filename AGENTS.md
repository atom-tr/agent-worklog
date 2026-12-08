# Worklog rules

- Secrets: NEVER read `.env*` or `.claude/settings.local.json`, and never print environment variables (`env`, `printenv`, `echo $TOKEN`). Never ask for or write tokens.
- Do NOT preload anything. Look up only when I mention a ticket ID or name.
- Read README.md first. Open log.md or notes/ only if README.md is insufficient. Do not redo work already recorded there.
- Subagent bootstrap: At the start of a conversation or before delegating, define subagents `wl-lookup` and `wl-digest` from `.agents/agents/*.md` using `define_subagent` if they are not already in the subagents pool.
- Lookup: delegate read-only lookups to subagent `wl-lookup`. If it is unavailable, run `bin/wl <ID|keyword>` directly. Full command reference (tags, dates, checks): skill `wl`.
- Large or noisy MCP data (Jira, Confluence, GitLab, Grafana, Kubernetes): delegate to subagent `wl-digest`. For a single small fact, call the MCP tool directly. If `wl-digest` is unavailable, call the MCP tool directly and save only the relevant part to notes/.
- Record work with scripts, not hand edits: `bin/wl-new <ID> "<title>"`, `bin/wl-log <ID> "<text>"`, `bin/wl-status <ID> <status>`, `bin/wl-tag <ID> <tags>`. They bump `updated` and reindex.
- After investigating, distill findings into README.md (Summary, Decisions, Working commands, Dead ends).
- Store plans in `tickets/<ID>/plans/` (plan documents only).
- Put test manifests, examples, drafts and other scratch files in `workarounds/<ID>/` (git-ignored). Do not add per-ticket ignore patterns to `.gitignore`.
- Provenance: every important claim in a ticket README.md (Summary, Decisions, Working commands, Dead ends) must end with a source reference: `(src: log.md#YYYY-MM-DD)` or `(src: notes/<filename>)`. README is a distilled view; log.md and notes/ are the source of truth. If a README claim conflicts with the source, trust the source and fix the README. Never cite `notes/raw-*` (git-ignored); distill the relevant part into a tracked note first. `bin/wl-check <ID>` verifies references.
- Files end with exactly one newline (`\n`) at EOF, no trailing blank lines, for clean git diff tracking.
- Write all documents, knowledges, notes, and runbooks in English.

## Preferences

Personal choices, set by the `wl-setup` skill (`/wl-setup` in Claude Code). Edit freely; the defaults below are the safe ones.

<!-- wl-setup:preferences:start -->
- Timezone: Asia/Ho_Chi_Minh (UTC+7) for all dates. Scripts read `WL_TZ`.
- Live systems: only plan and guide. NEVER run upgrade, modifying, or destructive commands on live systems; I run them.
- Git: never commit. I review the diff and commit.
- MCP writes: use only the write tools enabled in `.mcp.json`. Confirm with me before each write call.
- Troubleshooting: optimize first. Propose higher resource limits only when required.
<!-- wl-setup:preferences:end -->
