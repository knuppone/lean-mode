# Lean models

One line per role. Delete a line to fall back to the skill default.
Use `inherit-parent` or `auto` to run that role on the parent chat model.

```
interrogate reviewers: claude-opus-5-5-medium, claude-sonnet-5-5-high, gemini-4-neon-high
```

Hosts that cannot spawn named models still run interrogate with whatever subagents they have. Say which seats were dropped.
