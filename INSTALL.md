# Install

Lean is an Agent Skills plugin. One repo installs into Cursor, Claude Code, and Codex.

## One-shot local install

From this checkout:

```bash
./scripts/install-local.sh
```

That links the repo into Cursor's local plugins folder and tries Claude Code / Codex marketplace install when those CLIs are on your PATH.

Cursor reads the linked checkout live. Claude Code and Codex copy into a versioned cache under `~/.claude/plugins/cache` / `~/.codex/plugins/cache`. Bump `version` in `plugin.json` (and the host plugin manifests) before reinstalling, or those hosts keep the old copy. The install script runs Claude `update` and Codex remove+add after a bump. Codex reads the plugin from the marketplace checkout itself (`.agents/plugins/marketplace.json` uses a local `./` source), not from a pinned GitHub URL.

## Cursor

### Local (this machine)

```bash
mkdir -p ~/.cursor/plugins/local
ln -sfn /absolute/path/to/this/repo ~/.cursor/plugins/local/lean
```

Reload Cursor. Skills show as `/lean-mode`, `/why`, `/blast-radius`, `/deslop`, `/review-comments`, `/interrogate`. Plain talk is built into lean-mode and `AGENTS.md`, not a separate skill. Always-on rules come from `rules/lean.mdc`.

### From GitHub

```bash
git clone https://github.com/knuppone/lean-mode.git
ln -sfn "$(pwd)/lean-mode" ~/.cursor/plugins/local/lean
```

Or add [knuppone/lean-mode](https://github.com/knuppone/lean-mode) as a marketplace under Customize → Plugins.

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

From GitHub:

```text
/plugin marketplace add knuppone/lean-mode
/plugin install lean@lean
```

Claude Code prefixes plugin commands, so lean-mode may appear as `/lean:lean-mode` depending on version. Skills still load from the plugin's `skills/` tree.

## Codex

```bash
codex plugin marketplace add /absolute/path/to/this/repo
codex plugin add lean@lean
```

In a Codex session, open `/plugins`, trust the marketplace if asked, and install `lean`. Skills live under the plugin namespace (for example `$lean:lean-mode`).

From GitHub:

```bash
codex plugin marketplace add knuppone/lean-mode
codex plugin add lean@lean
```

## Skills CLI (any host)

```bash
npx skills add /absolute/path/to/this/repo
```

Or from GitHub:

```bash
npx skills add knuppone/lean-mode
```

That copies skills only. Keep `AGENTS.md` (or the plugin install) for always-on rules.

## Without a plugin

Copy `AGENTS.md` and `skills/` into a project. Agents that read `AGENTS.md` pick it up with no extra setup.

## Disable pstack

If pstack is still enabled, turn it off in each host's plugin UI so `/why` and `/interrogate` resolve to Lean's copies.
