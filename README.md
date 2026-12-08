# agent-worklog

Template for a ticket-keyed worklog that works as an AI agent "brain" for Claude Code.
Antigravity CLI (`agy`) is supported as a secondary agent via `AGENTS.md`, `.agents/` and `.gemini/`.
Nothing is preloaded: the agent looks a ticket up by ID or keyword only when asked, and records work through scripts.

## Layout

    AGENTS.md                 rules (agy reads it; CLAUDE.md imports it)
    CLAUDE.md                 @AGENTS.md + Claude Code overrides
    INDEX.md                  one line per ticket, generated, grep only
    SECURITY.md               threat model, token handling, vulnerability reporting
    tickets/<ID>/             README.md (distilled card), log.md (append-only), notes/, plans/
    workarounds/<ID>/         scratch files (git-ignored)
    bin/                      deterministic scripts (zero tokens)
    .agents/skills/wl/        workspace skill (.claude/skills symlinks here)
    .agents/skills/wl-setup/  first-time setup: asks your MCP access, permissions, preferences
    .agents/agents/           wl-lookup, wl-digest subagents (agy format)
    .agents/plugins/mcp/      agy MCP plugin; /wl-setup writes mcp_config.json (git-ignored)
    .claude/agents/           same subagents (Claude Code format)
    .mcp.json.example         MCP servers (Atlassian, GitLab); copy to .mcp.json
    .claude/settings.json     shared allowlist (bin/wl* only); your MCP permissions go to settings.local.json
    .gemini/antigravity-cli/  agy settings (allowlist bin/wl* only)
    extras/skills/            optional global skills
    examples/                 optional personal rules + GLOBAL.md to link
    runbooks/templates/       runbook template
    templates/                announcement template

## Setup

Requires bash 4+ and GNU coreutils/date (on macOS: `brew install bash coreutils`). `.claude/skills` is a symlink; on Windows clone with `git config core.symlinks true` or use WSL.

    # "Use this template" on GitHub, clone your copy, then in Claude Code:
    /wl-setup

`wl-setup` asks before it writes anything:

- which MCP servers (Atlassian, GitLab) and their URLs (tokens: see below, the agent never handles them)
- read-only or read + selected write tools (e.g. `jira_add_worklog`), and whether each call needs your approval
- personal preferences in `AGENTS.md`: timezone, live-system policy, git commit policy

It writes `.mcp.json` and `.claude/settings.local.json` (both git-ignored) and the `Preferences` block of `AGENTS.md`.
When you enable writes or agy, it also edits two tracked files with personal settings: `disallowedTools` in `.claude/agents/wl-digest.md` and MCP permissions in `.gemini/antigravity-cli/settings.json` (agy MCP servers go to the git-ignored `.agents/plugins/mcp/mcp_config.json`). Do not commit those lines.
Manual alternative: copy `.mcp.json.example` to `.mcp.json` and edit; it defaults to read-only.

### Tokens

Pick one. Both stay on your machine (git-ignored). The agent never asks for them.

Variables: `JIRA_PERSONAL_TOKEN`, `CONFLUENCE_PERSONAL_TOKEN` (Server/Data Center; Atlassian Cloud uses `JIRA_API_TOKEN`, `CONFLUENCE_API_TOKEN`), `GITLAB_PERSONAL_ACCESS_TOKEN`.

Option A - `.env` in the repo root, one `NAME=value` per line, loaded into the shell that starts the agent:

    chmod 600 .env
    set -a && source .env && set +a && claude

Option B - `.claude/settings.local.json`, add an `env` block yourself (Claude Code passes it to the MCP servers it starts):

    {
      "env": {
        "JIRA_PERSONAL_TOKEN": "...",
        "GITLAB_PERSONAL_ACCESS_TOKEN": "..."
      }
    }

Read [SECURITY.md](SECURITY.md) before adding tokens or enabling MCP writes: the agent guards are best-effort, not a hard boundary.

Then:

    bin/wl-new PROJ-123 "Upgrade ArgoCD" gitops,argocd
    bin/wl PROJ-123

Delete `tickets/EXAMPLE-1` once you have read it, then run `bin/wl-reindex`.

## Scripts

    wl <ID|keyword>             lookup (ID = direct path, keyword = grep INDEX.md)
    wl -t <tag>                 filter tickets by exact tag
    wl-new <ID> "<title>" [tags] create ticket
    wl-log <ID> "<text>"        append timestamped line to log.md, bump updated
    wl-status <ID> <status>     set status, bump updated
    wl-tag <ID> <tags>          set ticket tags (comma-separated, "-" to clear)
    wl-check <ID>               verify (src: ...) references in README.md (no raw-* notes)
    wl-day <from> [<to>]        log entries for a date or range (today, yesterday, YYYY-MM-DD)
    wl-migrate-tags [--dry-run] add tags field to legacy tickets
    wl-reindex                  rebuild INDEX.md
    install-global-skills       copy extras/skills/* to a global skills dir

INDEX format: `ID | status | title | aliases | tags | updated | path`. IDs: letters, digits, `_`, `-` only.

## Ticket card

`tickets/<ID>/README.md` holds Summary, Decisions, Working commands, Dead ends.
Every claim ends with `(src: log.md#YYYY-MM-DD)` or `(src: notes/<file>)`; `bin/wl-check <ID>` verifies them.
See `tickets/EXAMPLE-1`.

## Optional global skills

    deslop                      remove AI slop from the current diff
                                (adapted from https://github.com/cursor/plugins/tree/main/cursor-team-kit/skills/deslop, MIT, see its LICENSE)
    no-comments                 strip unnecessary comments from the current diff
                                (adapted from https://skills.sh/cursor/plugins/no-comments, MIT, see its LICENSE)
    daily-report-formatter      example: turn rough standup notes (VN/EN) into plain-text English for Slack;
                                edit the section headers to match your team standup template

    bin/install-global-skills                                       # Claude Code: ~/.claude/skills
    SKILLS_DIR=~/.gemini/antigravity-cli/skills bin/install-global-skills  # agy: set your agy skills dir

Existing skills are skipped; `--force` overwrites them.

Recommended upstream skill (not bundled, install from the source):

    # git-guardrails-claude-code: PreToolUse hook that blocks git push/reset --hard/clean
    # https://skills.sh/mattpocock/skills/git-guardrails-claude-code
    # -g: global (~/.claude/skills); without it the CLI installs into this repo and writes skills-lock.json
    npx skills@1.10.1 add https://github.com/mattpocock/skills --skill git-guardrails-claude-code -a claude-code -g

## Personal rules

See [examples/README.md](examples/README.md) to link the example rules and GLOBAL.md into your Claude Code / agy settings.

## Verify

- Claude Code: `/skills` lists `wl` and `wl-setup`, `/agents` lists `wl-lookup` and `wl-digest`, `/mcp` shows your servers.
- agy: `/skills` and `/agents`. Subagent discovery in agy has an open issue (google-antigravity/antigravity-cli #1270);
  if they are missing, AGENTS.md falls back to `bin/wl`.
- Ask "PROJ-123 status?" and check it runs `bin/wl` instead of grepping the repo.

## Security

Threat model, token handling, write access and vulnerability reporting: [SECURITY.md](SECURITY.md).
