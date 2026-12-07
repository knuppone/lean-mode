### Feature

**Smallest complete change for the new behavior. Prove it.**

The ladder, the proof bar, and Deslop from `../SKILL.md` are binding.

1. Read the code the change touches. List callers, tests, fixtures, and config the change must reach.
2. Apply The ladder. Name anything you skipped in one line.
3. If the change crosses a function boundary, name the data shape in a few lines in the work notes, then write the code. Do not run a separate design skill.
4. Prove the new behavior under The proof bar. New non-trivial logic leaves one small behavior test.
5. If the change touches a shared boundary, read and run [`../../blast-radius/SKILL.md`](../../blast-radius/SKILL.md).
6. When the design is contested, or the human asked for adversarial review, read and run [`../../interrogate/SKILL.md`](../../interrogate/SKILL.md). Report findings. Do not auto-fix them unless the human asks.
7. Read and run [`../../deslop/SKILL.md`](../../deslop/SKILL.md) on the diff.
8. Stop. Do not open a PR unless the human asked.

**Reply:** what you built, what you skipped, check and result, what was not checked. Include verified interrogate findings when that step ran.
