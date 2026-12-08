# Examples

Personal rules and instructions that pair well with this worklog. They are NOT active until you link them.
Rule files carry both Antigravity (`trigger`, `globs`) and Claude Code (`paths`) frontmatter.

    GLOBAL.md                 personal global instructions (tone, agent behavior, token efficiency)
    rules/code-style.md       comment/language/YAML style (scoped by paths)
    rules/environment.md      local workstation boundaries (no ps/ss/journalctl)
    rules/file-formatting.md  LF, single trailing newline, no trailing whitespace
    rules/infrastructure.md   declarative IaC, no hardcoded secrets, idempotent, pinned versions
    rules/mcp.md              optional, strict: MCP before shell/CLI, stop on auth failure
    rules/helm.md             keep values.yaml defaults (scoped to Helm files)

## Link (pick one scope)

Copy to your own location first if you want to edit them without touching this repo.

    # Claude Code, all projects
    ln -s "$PWD/examples/rules" ~/.claude/rules
    ln -s "$PWD/examples/GLOBAL.md" ~/.claude/CLAUDE.md

    # Claude Code, this workspace only (.claude/rules is not git-ignored; do not commit the link)
    ln -s ../examples/rules .claude/rules

For Antigravity, link `rules/` into the rules directory your agy version reads.
Existing `~/.claude/rules` or `~/.claude/CLAUDE.md`? `ln -s` fails instead of overwriting; back them up first.
