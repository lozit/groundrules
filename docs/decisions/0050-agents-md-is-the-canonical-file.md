<!-- generated-by: groundrules v1.13.0 -->
# 0050 — `AGENTS.md` carries the project context; `CLAUDE.md` imports it

**Date**: 2026-12-20
**Status**: Accepted — settles [ADR 0047](0047-agents-md-deferred-to-m2.md), amends [ADR 0029](0029-content-aware-claude-md-tailoring.md) (tailoring) and [ADR 0049](0049-m2-scoped-on-the-open-standards.md) (order of work)

## Context

[ADR 0049](0049-m2-scoped-on-the-open-standards.md) put `AGENTS.md` last in M2 because nothing
depended on it. [The intake of 2026-11-25](../../intake/2026-11-25-agents-md-canonical-and-a-bootstrap-without-questions.md)
changed that: projects are worked on from several harnesses at once, and the context must be read by
all of them without a copy per tool. The operator settled the order on 2026-12-20: `AGENTS.md`, then
a bootstrap that asks nothing when given a context file, then a `ticket` skill, then the remaining
steps of ADR 0049.

### Loading behaviour, re-measured (2026-12-20, Claude Code 2.1.353)

ADR 0047 asked for its test to be re-run before acting. Fresh `claude -p`, read tools denied:

| Files present | Loaded |
|---|---|
| none (control) | nothing |
| `AGENTS.md` alone | `AGENTS.md` |
| both, no import | **`CLAUDE.md` only** |
| `CLAUDE.md` importing `@AGENTS.md`, plus its own text | both |
| `CLAUDE.md` of one line, `@AGENTS.md` | `AGENTS.md` |

The first attempt returned *nothing* everywhere, the `CLAUDE.md` cases included: the directories were
under `/tmp`, where that version loaded no project file at all. The control is what exposed it.

## Decision

**1. Two generated files, two roles.** `AGENTS.md` holds the whole project context, worded for any
agent: it names **the act and the place** (*record it as an ADR in `docs/decisions/`*), not a
command. `CLAUDE.md` starts with `@AGENTS.md` and keeps only what Claude Code alone understands:
permissions, `.claude/`, plan mode, and the `/groundrules:*` shortcuts.

**2. `AGENTS.md` is never tailored against the global `CLAUDE.md`.** ADR 0029 drops the sections the
user's global already covers. That global exists on one machine, for one user, in one tool; dropping
a section from a file everyone reads is a hole for everyone else. Tailoring now applies to
`CLAUDE.md` alone.

**3. A foreign file still wins.** An existing `AGENTS.md` is left alone and gets a `CLAUDE.md` that
imports it. An existing unsigned `CLAUDE.md` means no `AGENTS.md` is generated beside it, since an
unimported one is ignored by Claude Code while looking installed.

**4. `migrate` offers the move, and a single `CLAUDE.md` remains a valid answer.** The move is a
rename plus a relocation of the Claude-only blocks, in the project's own wording. It triggers on
state (no `AGENTS.md`), never on a version number.

**5. `slim` and `verify-bootstrap` follow.** The 200-line budget applies to `AGENTS.md`;
`verify-bootstrap` reports a missing import as an error. `slim` no longer sends rules from an
`AGENTS.md` to `.claude/rules/`, which only Claude Code reads.

## Alternatives considered

- **A `CLAUDE.md` of strictly one line.** It loads, but loses plan mode, permissions and the
  shortcuts, or pushes them into a file other tools read. The intake allowed for this remainder.
- **A symlink.** One file, but no place for Claude-only content, and symlinks travel badly on Windows.
- **Rely on the `claude-md-and-agents-md` setting.** It is each user's setting; the import works
  without configuration.
- **Keep tailoring `AGENTS.md`.** Saves a few dozen duplicated lines for a user with a rich global,
  at the price of decision 2's hole.

## Consequences

### Positive
- Any harness that reads `AGENTS.md` gets the full context, and there is one copy to maintain.
- Step 2 of ADR 0049 (neutral wording) is done for the generated file; the skills' own text remains.

### Negative / Tradeoffs
- **A user with a rich global now loads some rules twice** (commits, verification, git workflow).
- Two files where there was one, and the import line is a single point of failure, hence the check.
- Projects that decline the move are no longer compared with a template by `migrate`.

### Neutral
- Only Claude Code's loading was measured. That other tools read the generated file well is expected
  from their documentation, not claimed; ADR 0049's rule on measured support stands.
- This repository's own `CLAUDE.md` is not converted here.
