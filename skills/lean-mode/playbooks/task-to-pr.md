### Task to PR

**Runs only when the human explicitly asks for task-to-PR or asks to continue a PR review loop. Never run on your own. Leave the PR open for the human to merge.**

The ladder, the proof bar, Deslop, and plain-talk voice from `../SKILL.md` are binding.

#### 1. Get the task and approval

- **Open PR or MR link**: continue that PR and open no new one. Read it with comments (`gh pr view --comments` on GitHub, `gitlab-mr` or `glab` on GitLab, or the project's PR tool). Work on the PR's branch (reuse the worktree that already has it from `git worktree list`, or add a new worktree for that branch; create no new branch). Skip step 3. In step 4, seed `decisions` from findings already rejected on the PR, start `round` one past the highest `lean-review (round N)` marker (or 1 if none), run 4b and 4c first, then continue with 4a.
- **Ticket URL or ID**: read it with `gh issue view --comments` for GitHub issues, or the matching connector or MCP tool for other trackers. If no tool is available, ask the human to paste the ticket text. Never guess ticket content.
- **Plain text or no argument**: use that text plus what was discussed in chat.
- Restate the task in one or two sentences and give the plan in plain words. State explicitly that the plan pushes a branch, opens the PR (unless continuing one), posts review comments, and replies to and resolves threads on the forge. Wait for the human's go before starting. Ask before expanding scope.

#### 2. Worktree and branch

- Reuse the current checkout if it is already a linked worktree (`git rev-parse --path-format=absolute --git-dir --git-common-dir` prints two different paths).
- Otherwise create a worktree from the up-to-date default branch using the host's worktree tool when available, or `git worktree add`. Link the worktree or PR to the chat if the host supports it.
- Create a feature branch following the repo's naming convention, or `feat/<slug>` / `fix/<slug>` (skip when continuing an open PR).

#### 3. Implement, prove, and open the PR

- Implement using the matching playbook ([`feature.md`](feature.md), [`bug-fix.md`](bug-fix.md), or [`refactoring.md`](refactoring.md)). Run the repo's tests and linters and gate on exit code.
- Open the PR using [`opening-a-pr.md`](opening-a-pr.md). Pass the body with `--body-file` (or equivalent), follow the repo's PR template when it has one, and link the ticket when present. Skip its final stop step and enter step 4.

#### 4. Review loop

Keep a `round` counter starting at 1 and a `decisions` list of rejected findings with their reasons.

##### 4a. Fresh review

Start a new subagent with no prior conversation context (general-purpose, not a fork) and wait for its result. If the host has no subagent tool, run a fresh headless CLI invocation of your agent. If neither is available, review from the diff only and state in the final report that the review was not independent.

Kickoff line one: `Read <path-to-skills/lean-mode/SKILL.md> before anything else.` Resolve that path from this repo's `skills/` tree.

Reviewer brief:

> Review PR `<ref>` checked out at `<worktree-path>`. This is review round `<N>`. Change no code. The human approved posting this review on the PR.
> 1. Read the diff and the connected code (callers, callees, tests, docs). Treat `shortcut:` comments as decisions unless the stated limit is already crossed.
> 2. Skip decisions already made unless you have a new concrete case: `<decisions>`.
> 3. Report only concrete-case findings (no style taste, no vague worries), grouped by severity:
>    - **Must fix**: bug, broken caller, edge case at a limit, security hole, data loss, concurrency or scale failure at expected load.
>    - **Should fix**: risky new logic with no test, real slowness, dead code, duplication, unused flexibility, or abstractions and dependencies the task does not need.
>    - **Nice to have**: smaller or faster clear improvements.
> 4. Each finding states in plain words what the code does, the concrete failure or waste, the smallest fix, and what happens if skipped.
> 5. Post all findings as one review. On GitHub, write `{"event":"COMMENT","body":"...","comments":[{"path":"...","line":N,"side":"RIGHT","body":"..."}]}` to a temp file and run `gh api repos/{owner}/{repo}/pulls/<n>/reviews --input <file>`. Use `start_line` plus `line` for a range. Prefix every inline comment body with `**lean-review (round <N>): <group>**`. On GitLab or other hosts, post one equivalent review or batch of inline comments with the same prefix.
> 6. Check every line against `gh pr diff <n>` (or the forge diff). GitHub rejects the whole review if one comment targets a line outside the diff. Put out-of-diff findings on the nearest changed line or in the review body.
> 7. If there are no findings, post a review with only the body `lean-review (round <N>): no findings.`
> 8. Return finding counts per group and the review URL.

##### 4b. Collect everything open

Fetch unresolved review threads, review bodies, and plain PR or MR comments from all authors (the fresh reviewer, humans, Bugbot, and other tools).

On GitHub:

```bash
gh api graphql -F owner='{owner}' -F repo='{repo}' -F pr=<n> -f query='
query($owner:String!,$repo:String!,$pr:Int!){repository(owner:$owner,name:$repo){pullRequest(number:$pr){
  reviewThreads(first:100){nodes{id isResolved isOutdated path line
    comments(first:50){nodes{author{login} body url}}}}
  reviews(first:50){nodes{author{login} body state submittedAt url}}
  comments(first:100){nodes{author{login} body createdAt url}}}}}'
```

On GitLab, use `gitlab-mr` when available, else `glab`. On other hosts, use the project's documented PR tool.

A comment is from the fresh reviewer only when its body starts with `**lean-review`. Treat everything else as human or another tool.

##### 4c. Judge, fix, answer, resolve

Read and run [`../../review-comments/SKILL.md`](../../review-comments/SKILL.md) on all open items. That handles verification, fixes, Deslop, normal commits without force-push (so inline comments stay anchored), plain-talk replies via `--body-file`, and resolving fixed and automated threads while leaving rejected human threads open. Skip its Bugbot wait loop because this loop drives subsequent rounds.

- Treat real findings at any review severity (`Must fix`, `Should fix`, `Nice to have`) as `fix`. Treat false positives (proved from code or test) and intended decisions (backed by the ticket, chat, docs, or earlier PR) as `leave`.
- Do not accept a finding only because it was written down, and do not reject one only because it adds work.
- For an `ask` item (cannot tell if a behavior was intended), finish the other items in this round, then pause and ask the human before starting the next round.
- On GitHub, reply and resolve via GraphQL:

```bash
gh api graphql -f id='<thread id>' -F 'body=@<file>' -f query='mutation($id:ID!,$body:String!){addPullRequestReviewThreadReply(input:{pullRequestReviewThreadId:$id,body:$body}){comment{url}}}'
gh api graphql -f id='<thread id>' -f query='mutation($id:ID!){resolveReviewThread(input:{threadId:$id}){thread{isResolved}}}'
```

- Append every rejected finding and its reason to `decisions`.

##### 4d. Continue or stop

- Stop when the last round's fresh reviewer posted no findings and the only unresolved threads are human threads you already answered and left open.
- If an `ask` item needs the human, stop after handling the rest of the round and ask.
- Otherwise increment `round` and return to step 4a.
- After round 10 with items still open, stop, report what remains, and ask the human whether to run more rounds.

**Reply:** PR or MR URL, rounds run, what changed and was fixed (with proof check and result), what was rejected and why, human threads left open or waiting for an answer, what was not checked, and that the PR is open for the human to merge.
