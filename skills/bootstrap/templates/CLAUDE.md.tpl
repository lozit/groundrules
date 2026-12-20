<!-- generated-by: groundrules v1.13.0 -->
@AGENTS.md

# Claude Code only

> The project context lives in `AGENTS.md`, imported above and read by every other tool. Add a rule **there**, not here; this file keeps only what Claude Code alone understands.
{{GLOBAL_CLAUDE_NOTE}}
## Permissions and settings

- `.claude/settings.json` — team config, checked into git. Pre-allow safe permissions via `/permissions` (e.g., `"Bash(npm run *)"`, `"Bash(git status)"`); optionally a `deny` list and a `PreToolUse` guard for destructive commands
- `.claude/rules/*.md` — rules for one file type or folder (`paths:` frontmatter), loaded on demand. **Claude Code alone reads them**: a rule every tool needs belongs in `AGENTS.md`
- `.claude/skills/`, `.claude/agents/`, `.claude/hooks/` — automations. If you do something more than once a day, automate it

## Workflow

- **groundrules shortcuts** for what `AGENTS.md` asks: `/groundrules:checkpoint` (the capture ritual), `/groundrules:add-adr`, `/groundrules:learn`, `/groundrules:close`, `/groundrules:prd`, `/groundrules:premortem`, `/groundrules:realize` (hands a task to the loop)
- **Plan mode** (`shift+tab`) before any interactive, non-trivial change; **`/rewind`** (or `Esc Esc`) restores pre-edit checkpoints
- **`/compact [hint]`** mid-task to compress context; **`/clear`** when switching tasks
- **Git worktrees** for parallel sessions: `claude --worktree <name>`
- **Delegation > pair-programming**: give **goal**, **constraints**, and **acceptance criteria** in the first message, rather than guiding line by line
