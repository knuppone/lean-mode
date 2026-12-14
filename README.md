# Lean

A small engineering discipline for AI agents. Smallest complete change. Proof on the real artifact. Plain talk. A PR only when you ask.

Installs as a plugin for **Cursor**, **Claude Code**, and **Codex**.

## Install

```bash
./scripts/install-local.sh
```

Or from GitHub: [knuppone/lean-mode](https://github.com/knuppone/lean-mode). Host-by-host steps: [INSTALL.md](INSTALL.md).

```text
lean-mode fix the retry so a timed-out job cannot run twice
```

## What you get

| Piece | Role |
|---|---|
| [AGENTS.md](AGENTS.md) | Always-on rules. Plain talk, ladder, proof bar, routing. |
| [skills/lean-mode](skills/lean-mode/SKILL.md) | Router plus seven playbooks. Plain talk is built in. |
| [skills/why](skills/why/SKILL.md) | Answer from commits and PR discussion. |
| [skills/blast-radius](skills/blast-radius/SKILL.md) | Prove the one fact that makes a change safe. |
| [skills/deslop](skills/deslop/SKILL.md) | Strip comment and prose slop. |
| [skills/review-comments](skills/review-comments/SKILL.md) | Verify Bugbot and human PR comments, reply, wait for Bugbot rerun. |
| [skills/interrogate](skills/interrogate/SKILL.md) | Multi-model break-it review. Verified findings only. |

Optional model list for interrogate: [models.md](models.md).

## Playbooks

| Playbook | When |
|---|---|
| investigation | Read-only question |
| bug-fix | Defect |
| feature | New or changed behavior |
| refactoring | Behavior-preserving restructure |
| opening-a-pr | You asked to commit, push, or open a PR |
| task-to-pr | End-to-end task to reviewed PR (worktree, PR, fresh-agent review loop), only when asked |
| babysit | PR status, conflicts, review threads plus CI |

## Levels

`lite`, `full` (default), `ultra`, `off`. Pass as the first word after the mode name.

## Plugin layout

| Host | Manifest |
|---|---|
| Agent Plugins / shared | [plugin.json](plugin.json) |
| Cursor | [.cursor-plugin/](.cursor-plugin/) + [rules/](rules/) |
| Claude Code | [.claude-plugin/](.claude-plugin/) |
| Codex | [.codex-plugin/](.codex-plugin/) + [.agents/plugins/](.agents/plugins/) |

## License

MIT. See [LICENSE](LICENSE).
