### Bug fix

**Reproduce. Root-cause. Smallest fix that the evidence justifies. Prove it.**

The ladder, the proof bar, and Deslop from `../SKILL.md` are binding.

1. Reproduce on the real surface. When a live failure, log, or command exposed the problem, re-run that same check.
2. Form candidate hypotheses. Rule them out with runtime evidence until one mechanism survives. Drop a hypothesis the evidence kills. Do not ship belt-and-suspenders that "might help".
3. Before changing a regression-prone path, read and run [`../../why/SKILL.md`](../../why/SKILL.md) on that path.
4. Grep every caller of the code you will change. Fix the root cause once in the shared code under The ladder.
5. When a local test is cheap, land the failing test before the fix.
6. Prove the original repro now passes under The proof bar. Paste the failing-then-passing output.
7. If the fix touches a shared boundary, read and run [`../../blast-radius/SKILL.md`](../../blast-radius/SKILL.md).
8. Read and run [`../../deslop/SKILL.md`](../../deslop/SKILL.md) on the diff.
9. Stop. Do not open a PR unless the human asked.

**Reply:** what was broken, root cause, fix, check and result, what was not checked.
