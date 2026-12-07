---
name: interrogate
description: >-
  Adversarial multi-model review. Different models try to break a change, and
  only findings proven by a rerun survive. Use for /interrogate, interrogate,
  "break this", "stress-test this", or contested design under lean-mode.
  Reports findings. Does not apply fixes.
disable-model-invocation: true
---

# Interrogate

Adversaries try to break a change. A finding survives only when a rerun proves it. Report findings. Do not apply fixes.

## Frame

1. Scope is what the human names. Otherwise the branch diff from its merge base with the base branch, through the working tree.
2. Restate intent in a few lines from the human's message, the commits, and the PR or MR body. Ask only when intent is still unclear.

## Models

Read `interrogate reviewers` from the repo root [`models.md`](../../models.md) when that file exists. Otherwise use `claude-opus-5-5-medium`, `claude-sonnet-5-5-high`, `gemini-4-neon-high`. One adversary per list entry. An `auto` or `inherit-parent` entry means the parent model. If the host rejects a model id, use the nearest valid one of the same family or drop that seat, keep at least two adversaries when the host allows, and say so. If the host cannot spawn parallel model seats, run one careful adversary pass and say that multi-model fan-out was unavailable.

## Fan out

Give each adversary its own git worktree when possible, otherwise its own directory under a temp folder named `lean-interrogate-<slug>`. Copy the scope's uncommitted changes into each worktree.

Spawn all adversaries in parallel with the host's subagent tool, using a general-purpose agent type and the chosen model when the host supports it. Each kickoff gets the scope, the intent, its worktree path, and this brief:

> Break this change. Prove each finding with a run against the real code, such as a failing test, a repro script, or command output that shows the wrong behavior. For a design with no code, probe the current tree or a throwaway prototype in your worktree. Keep repros in your own worktree. Report each finding with a title, the exact command, the output it printed, and the output the intent requires. Leave out anything you did not run. That covers style, naming, structure, and risks that need a future change to matter. No findings is a valid result.

Kickoff line one for each adversary: `Read <path-to-skills/lean-mode/SKILL.md> before anything else.` Resolve that path from this repo's `skills/` tree. They still apply no fixes. They only hunt and prove.

## Verify

For each claimed finding, rerun its command yourself from the parent chat. Keep it when the output shows a failure that breaks the intent. Drop the rest. Merge findings that share a root cause. Adversaries find different failures, so keep every verified finding, not one adversary's list.

## Reply

- **Intent**: the restatement.
- **Findings**: for each verified finding, the command, its output, how it breaks the intent, and which adversaries found it. Say "no verified findings" when none survive.
- **Dropped**: per adversary, the count dropped and why.
