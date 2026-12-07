---
name: blast-radius
description: >-
  Find what a change could break beyond the diff, and prove the one fact that
  makes it safe by running real code. Use for /blast-radius, blast-radius,
  "what could this break", or when lean-mode touches a shared boundary.
disable-model-invocation: true
---

# Blast radius

Listing callers is not the job. Grep finds those. The job is breakage grep will miss, proven by a run.

## Certainty ladder

For the safety fact, get as far down this list as is cheap, and say where you stopped.

1. You said so. Worthless alone.
2. You pointed at a real `file:line`.
3. You walked the bad case and showed it cannot reach.
4. You ran a script or test against the real code that fails loud if you are wrong.
5. You reproduced it in the running app.

Step 4 is the usual bar.

## Steps

1. Read the change. Diff, symbols added or deleted, and behavior the diff does not spell out.
2. Name the one fact the change is safe because of. Spend time here, not on a long maybe list.
3. Look where grep stops. Library source and pinned version, timing and teardown, wire formats, DB columns, feature flags, code three hops downstream.
4. Keep confirmed risks. List cleared checks separately. Cite real `file:line`. Never invent a caller.
5. Prove the one fact with a run. Paste the command and output. If you could not prove it, write `unproven`.

Skip multi-model bakeoffs. One careful pass with a real run is the bar.

## Reply

- What changed, including the non-obvious part.
- The one safety fact, the certainty step reached, and the proof (or `unproven`).
- Risks that remain, each with `file:line`, likelihood, and cost.
- Cleared checks.
- The cheapest follow-up check before merge.
