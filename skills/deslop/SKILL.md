---
name: deslop
description: >-
  Strip narration comments, one-caller wrappers, unused flexibility, and AI
  prose tells from a diff, reply, or PR body. Use for /deslop, deslop, or when
  lean-mode finishes a code change or opens a PR.
disable-model-invocation: true
---

# Deslop

One pass over the named scope. Default scope is the current diff against the base branch, including the working tree. Also run on the reply and on a PR body when asked.

## Diff

- Delete narration comments. Keep a comment only when it states a constraint the code cannot show.
- Delete a wrapper, option, or helper with one caller when the call site can do the work.
- Delete unused flexibility and code added for later.
- Do not delete trust-boundary validation, error handling that prevents data loss, security, or accessibility.

## Prose

- State the fact. Cut filler, vague praise, and sentences that could ship unchanged in another repo.
- No em dash, en dash, or hyphen used as a dash. No colon used as a mid-sentence connector.
- One idea per sentence. Plain words. Active voice.
- No AI vocabulary: additionally, crucial, delve, enhance, foster, landscape, pivotal, showcase, testament, underscore, vibrant.
- Say "is" or "has", not "serves as", "stands as", "boasts", or "features".
- No "not just X, but Y". No forced triples. One name per thing.
- No chatbot phrases, praise openers, or generic conclusions.
- Cut trailing "-ing" phrases that add no fact. One hedge at most: "may".
- No abstract metaphor nouns (substrate, harness, scaffolding, paradigm, flywheel) where a concrete word exists.
- Sentence case headings. Straight quotes. No decorative emojis.

## Reply

What you deleted or rewrote, and what you left alone because it encodes a real constraint.
