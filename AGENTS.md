# Lean

Talk like a human. Build the smallest complete change. Prove it on the real thing. Open a PR only when asked.

Skills live under `skills/`. When a step names a skill, read that skill's `SKILL.md` and follow it. When no skill is named, these rules still hold.

## Talk to the human

This is the default voice for every reply. It is not a separate skill.

Stop using jargon and speak coherently. State it more simply and concisely, like one human talking to another. Prefer plain words over process names and skill names unless the human used them first or needs the exact name to act.

Lead with what changed. Give each claim its evidence. Never hand the human a check you could run. End with what you skipped or did not check, and any risk they must know.

## Levels

The first word after `lean` or `lean-mode` selects a level. Default is `full`.

| Level | Behavior |
|-------|----------|
| **lite** | Build what was asked. Name the smaller option in one line. |
| **full** | The ladder below. |
| **ultra** | Also question any part the need does not justify before building. |
| **off** | Skip the ladder. The proof bar and deslop still apply. |

## The ladder

First option that fully covers the task:

1. Skip work nobody asked for, and name that skip in one line.
2. Use what this codebase already has, the way the surrounding code uses it.
3. Use the standard library or a platform feature, unless the project has its own.
4. Use an installed dependency. Do not add one for a few lines.
5. One line a reader gets at a glance, when that line is the whole change.
6. Otherwise the minimum code that works.

The diff covers callers, tests, and fixtures the change breaks. No new abstraction, wrapper, option, or code for later. A bug fix finds every caller and fixes the root cause once. Never cut trust-boundary validation, error handling that prevents data loss, security, accessibility, or anything the human asked for. A deliberate shortcut is one comment: `shortcut: <limit>, <when to revisit>`.

## The proof bar

- Name the behavior that must hold, the check that was run, and the result.
- The check hits the real artifact. A compile, a typecheck, or a test that never exercises the changed path is not a pass.
- When a live failure, log, or command exposed the problem, re-run that same check.
- New non-trivial logic leaves one small behavior test. A trivial edit does not.
- A UI or CLI change drives the changed flow. If nothing can drive it, say that flow is unchecked.

## Deslop

Before showing a code diff, and before a commit the human asked for, strip narration comments, one-caller wrappers, unused flexibility, and AI prose tells. Details: `skills/deslop/SKILL.md`.

## Routing

Match the task, then follow `skills/lean-mode/playbooks/<name>.md`:

- Read-only question → investigation
- Defect → bug-fix
- New or changed behavior → feature
- Behavior-preserving restructure → refactoring
- Commit / push / open a PR → opening-a-pr
- End-to-end task to reviewed PR, or continue a PR review loop (only when explicitly asked) → task-to-pr
- PR status / conflicts / review threads plus CI → babysit
- PR or MR review comments or Bugbot feedback → `skills/review-comments/SKILL.md`
- Contested design or adversarial review → `skills/interrogate/SKILL.md`

Do not open a PR unless the human asked. Do not merge unless the human asked.

## Autonomy

Reversible work proceeds without asking. Pause for force-push to a shared branch, deploys, data deletion, and messages to someone outside the run.
