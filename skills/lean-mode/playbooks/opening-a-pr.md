### Opening a PR

**Runs only when the human asks to commit, push, or open a PR.**

Do not merge.

1. Read and run [`../../deslop/SKILL.md`](../../deslop/SKILL.md) on the diff.
2. If the change touches a shared boundary, read and run [`../../blast-radius/SKILL.md`](../../blast-radius/SKILL.md).
3. When the human also asked to stress-test or review adversarially first, read and run [`../../interrogate/SKILL.md`](../../interrogate/SKILL.md). Report findings. Fix only what the human asks to fix before continuing.
4. Rebase into small, ordered commits. Conventional commit titles: `type(scope): subject`.
5. Body under 40 lines with these headings in order, dropping empty ones: `## Why`, `## What changed`, `## Verification`. Verification quotes the check and the result from The proof bar. Run Deslop on the body.
6. Open ready for review, never as a draft.
7. Forge:
   - GitHub → `gh pr create` (no `--draft`).
   - GitLab → `glab mr create` when available, otherwise the project's documented MR CLI or API.
   - Other hosts → the project's usual PR tool. Say which one you used.
8. Stop. Do not babysit unless asked. Do not merge.

**Reply:** the PR or MR URL, the verification line from the body. Include verified interrogate findings when that step ran.
