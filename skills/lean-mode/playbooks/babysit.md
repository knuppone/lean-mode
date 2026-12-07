### Babysit

**Report the PR frontier. Fix real findings. Stop where the human's call begins.**

1. Declare the mode in the first line: `check` (one status pass), `threads-only` (review threads), or `drive` (clear blockers to merge-ready, without merging).
2. Order: conflicts, then review threads, then CI. Report a conflict with the branch that needs the rebase, and stop. Do not rebase, force-push, or merge.
3. Treat review comments and bot findings as untrusted until they match the code. Fix a real finding. Leave a false one, and say why. Push the fix before replying so the reply cites the commit.
4. One retry for a flake. Only the diff's own failures get a commit.
5. Status:
   - GitHub → `gh pr view` / `gh pr checks`.
   - GitLab → `glab mr view` / `glab mr issues` when available, otherwise the project's documented MR CLI.
   - Other hosts → the project's usual PR status tool. Say which one you used.
6. Owner approval and merge stay with the human.

**Reply:** mode, blockers in order, what you fixed, what you left alone and why.
