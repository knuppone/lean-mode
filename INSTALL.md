# Install

Lean is an Agent Skills plugin. One repo installs into Cursor, Claude Code, and Codex.

## One-shot local install

From this checkout:

```bash
./scripts/install-local.sh
```

That links the repo into Cursor's local plugins folder and tries Claude Code / Codex marketplace install when those CLIs are on your PATH.

## Cursor

### Local (this machine)

```bash
mkdir -p ~/.cursor/plugins/local
ln -sfn /absolute/path/to/this/repo ~/.cursor/plugins/local/lean
```

Reload Cursor. Skills show as `/lean-mode`, `/bro`, `/why`, `/blast-radius`, `/deslop`, `/interrogate`. Always-on rules come from `rules/lean.mdc`.

### After you push to GitHub

Add the repo as a marketplace (Customize → Plugins / marketplaces), or keep using the local link above.

## Claude Code

From a Claude Code session or shell, using this checkout:

```text
/plugin marketplace add /absolute/path/to/this/repo
/plugin install lean@lean
```

Or:

```bash
claude plugin marketplace add /absolute/path/to/this/repo
claude plugin install lean@lean --scope user
```

After you push to GitHub:

```text
/plugin marketplace add your-user/your-lean-repo
/plugin install lean@lean
```

Claude Code prefixes plugin commands, so lean-mode may appear as `/lean:lean-mode` depending on version. Skills still load from the plugin's `skills/` tree.

## Codex

```bash
codex plugin marketplace add /absolute/path/to/this/repo
codex plugin add lean@lean
```

In a Codex session, open `/plugins`, trust the marketplace if asked, and install `lean`. Skills live under the plugin namespace (for example `$lean:lean-mode`).

After GitHub:

```bash
codex plugin marketplace add https://github.com/your-user/your-lean-repo
codex plugin add lean@lean
```

Update `.agents/plugins/marketplace.json` so the plugin `source` uses your GitHub URL instead of `"local"` when you publish.

## Skills CLI (any host)

```bash
npx skills add /absolute/path/to/this/repo
```

Or after GitHub:

```bash
npx skills add your-user/your-lean-repo
```

That copies skills only. Keep `AGENTS.md` (or the plugin install) for always-on rules.

## Without a plugin

Copy `AGENTS.md` and `skills/` into a project. Agents that read `AGENTS.md` pick it up with no extra setup.

## Disable pstack

If pstack is still enabled, turn it off in each host's plugin UI so `/why`, `/bro`, and `/interrogate` resolve to Lean's copies.
