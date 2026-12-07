### Refactoring

**Behavior stays. Structure changes only as far as The ladder allows. Prove it.**

The ladder, the proof bar, and Deslop from `../SKILL.md` are binding.

1. Name the behavior that must stay identical, and the check you will re-run.
2. Apply The ladder. Prefer deletion and collapsing one-caller wrappers over new layers.
3. Make the change. Keep error handling and validation that moved code already had.
4. Prove the same checks still pass under The proof bar. Say which behavior you compared.
5. If the change touches a shared boundary, read and run [`../../blast-radius/SKILL.md`](../../blast-radius/SKILL.md).
6. Read and run [`../../deslop/SKILL.md`](../../deslop/SKILL.md) on the diff.
7. Stop. Do not open a PR unless the human asked.

**Reply:** what changed in structure, which behavior stayed, check and result, what was not checked.
