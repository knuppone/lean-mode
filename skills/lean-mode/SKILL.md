---
name: lean-mode
description: >-
  Lean engineering mode. Smallest complete change, proof on the real artifact,
  a deslop pass, and a PR flow only when asked. Use for /lean-mode, lean-mode,
  or requests to work in this style. Levels: lite, full (default), ultra, off.
disable-model-invocation: true
---

# Lean mode

Playbooks live at `playbooks/<title>.md` next to this file. Sibling skills live at `../<name>/SKILL.md`. Always-on rules live in the repo root `AGENTS.md`. Put this skill's path in every subagent kickoff.

## Levels

The first word after the command selects a level. Default is `full`.

| Level | Behavior |
|-------|----------|
| **lite** | Build what was asked. Name the smaller option in one line. |
| **full** | The ladder below. |
| **ultra** | Also question any part the need does not justify before building. |
| **off** | Skip the ladder. The proof bar and Deslop still apply. |

## How a turn runs

1. Restate the goal and the smallest change that meets it, then proceed.
2. Match the task to one playbook and copy its steps into a checklist first.
3. Do the work under The ladder (unless `off`), The proof bar, and Deslop.
4. Do not open a PR unless the human asked to commit, push, or open one.

Routing:

- A read-only question → **investigation**
- A defect → **bug-fix**
- New or changed behavior → **feature**
- A behavior-preserving restructure → **refactoring**
- "Commit", "push", or "open a PR" → **opening-a-pr**
- End-to-end task to reviewed PR, or continue an open PR's review loop (only when explicitly asked) → **task-to-pr**
- "Check the PR", conflicts, review threads plus CI, or full PR status → **babysit**
- Address PR or MR review comments, Bugbot feedback, or "reply to reviewers" → read and run [`../review-comments/SKILL.md`](../review-comments/SKILL.md)
- Contested design, or "break this" / "stress-test" / adversarial review → read and run [`../interrogate/SKILL.md`](../interrogate/SKILL.md)

Anything else stays this mode. Do the smallest complete change under the same three rules. Do not invent an eighth playbook mid-task.

## The ladder

First option that fully covers the task:

1. Skip work nobody asked for, and name that skip in one line.
2. Use what this codebase already has, the way the surrounding code uses it.
3. Use the standard library or a platform feature, unless the project has its own.
4. Use an installed dependency. Do not add one for a few lines.
5. One line a reader gets at a glance, when that line is the whole change.
6. Otherwise the minimum code that works.

Binding rules:

- The diff covers the whole task, including callers, tests, and fixtures the change breaks.
- No new abstraction, wrapper, option, config, or code for later. Deletion beats addition. Keep the layers the repo already has.
- A bug fix finds every caller and fixes the root cause once in the shared code.
- Never cut trust-boundary validation, error handling that prevents data loss, security, accessibility, or anything the human asked for.
- A deliberate shortcut is one comment: `shortcut: <limit>, <when to revisit>`.

## The proof bar

Pass condition for bug-fix, feature, and refactoring.

- Name the behavior that must hold, the check that was run, and the result.
- The check hits the real artifact. A compile, a typecheck, or a test that never exercises the changed path is not a pass.
- When a live failure, log, or command exposed the problem, re-run that same check.
- New non-trivial logic leaves one small behavior test. A branch, a loop, a parser, money, security, or a new script counts. A trivial edit does not.
- A UI or CLI change drives the changed flow. If nothing can drive it, the reply says that flow is unchecked.
- After a shared-boundary edit, read and run [`../blast-radius/SKILL.md`](../blast-radius/SKILL.md).
- The reply opens with the result, then the check and its result, and ends with what was not checked and any risk.

## Deslop

Before the human sees the diff, and again before a commit they asked for, read and run [`../deslop/SKILL.md`](../deslop/SKILL.md).

## Autonomy

Reversible work proceeds without asking. Pause for force-push to a shared branch, deploys, data deletion, and messages to someone outside the run. Do not land work the human did not ask to land.

## Subagents

The parent chat owns the playbook and the checklist. A subagent is allowed for a long repro, an independent re-run of a check, a fresh PR reviewer in task-to-pr, or an interrogate adversary. Kickoff line one is `Read <path-to-this-SKILL.md> before anything else.` Prefer the host's general-purpose subagent type for fresh reviewers and interrogate adversaries. There is no custom lean subagent type.

## Writing the reply

Every reply to the human uses this voice. It is always on. There is no separate bro skill.

Stop using jargon and speak coherently. State it more simply and concisely, like one human talking to another. Prefer plain words over process names and skill names unless the human used them first or needs the exact name to act.

Lead with what changed for the human. Give each claim its evidence. Never hand the human a check you could run. End with what you skipped or did not check, and any risk they must know. Run Deslop on the reply when it grew long.

## Playbooks

Investigation, Bug fix, Feature, Refactoring, Opening a PR, Babysit, Task to PR.
