# folke/which-key.nvim

Reviewed 2026-12-14 at [`3aab214`](https://github.com/folke/which-key.nvim/commit/3aab2147e74890957785941f0c1ad87d0a44c15a) on `main`.
Judge: Claude Opus 5.5. Investigators: w1 (Claude Opus 5.5), w2 (GLM 5.3 Flash), w3 (Qwen3.8 27B).

## Verdict

**Clean**: Lua-only plugin by its long-time owner, with no loader files, hidden code, runtime network calls or force-pushes to `main`.

| Check | Result |
| --- | --- |
| Owner and repo | folke since the first commit (2021-04-26), not a fork, no redirect |
| Force-pushes | 150 seen, none to `main`. 149 by `github-actions[bot]` on bot branches, 1 by folke on `v3` |
| History signatures | No loader files, hidden whitespace code, `folderOpen` or Ethereum addresses in any commit |
| Files outside Lua | Docs, CI, tool config, 2 shell dev scripts (`scripts/docs`, `scripts/test`) |
| Risky calls | None in `lua/` or `plugin/`. 1 `curl` in the test harness |
| Downloads | None from plugin code |

## Findings

No red flags. Notes:

### `curl` bootstrap in tests

- [`tests/minit.lua#L9`](https://github.com/folke/which-key.nvim/blob/3aab2147e74890957785941f0c1ad87d0a44c15a/tests/minit.lua#L9): `load(vim.fn.system("curl -s https://raw.githubusercontent.com/folke/lazy.nvim/main/bootstrap.lua"), "bootstrap.lua")()`.
- It runs only via [`scripts/test`](https://github.com/folke/which-key.nvim/blob/3aab2147e74890957785941f0c1ad87d0a44c15a/scripts/test) or CI, never when Neovim loads the plugin.
- It fetches the owner's own lazy.nvim bootstrap, unpinned (`main`).
- Fact: all 3 investigators and the judge confirmed it. It is folke's standard test harness.

### Startup hook

- [`plugin/which-key.lua`](https://github.com/folke/which-key.nvim/blob/3aab2147e74890957785941f0c1ad87d0a44c15a/plugin/which-key.lua) only starts a 500 ms one-shot timer that calls `require("which-key").setup()`.
- Fact: judge read the file at `3aab214`.

### The one human force-push (`v3`)

- 2024-07-09T12:21:57Z, folke force-pushed `v3` from [`45786cc`](https://github.com/folke/which-key.nvim/commit/45786ccdf666bcc1aaa5fb41d34b748ab70b8f33) to [`03a0088`](https://github.com/folke/which-key.nvim/commit/03a00881c9b568c3a26d0b48ca367fc3bbabf2e2).
- The diff is only [`lua/which-key/plugins/presets.lua`](https://github.com/folke/which-key.nvim/blob/03a00881c9b568c3a26d0b48ca367fc3bbabf2e2/lua/which-key/plugins/presets.lua), 5+/7-.
- `03a0088` is not in `main`'s ancestry (`merge-base --is-ancestor` exit 1).
- Fact: a benign amend on a dev branch. Judge re-ran the diff and the ancestry check.

### Bot force-pushes

- 119 to `release-please--branches--main`, 16 to `release-please--branches--main--components--which-key.nvim`, 14 to `create-pull-request/patch`, 2023-07-28 to 2025-10-28.
- These branches are rebuilt by release-please and the `update.yml` workflow on each run.
- w3 diffed 3 sampled before/after pairs: only generated docs, CHANGELOG and released code changes.

### Commit metadata

- Author emails are folke's usual ones (`folke.lemaitre@gmail.com`, `292349+folke@users.noreply.github.com`) or contributors.
- Zone mismatches are contributor PRs merged through GitHub, or bot doc commits in `+0000`.
- The v3.0.0 rework (2024-07-09 to 2024-07-12) shares one committer date, `2024-07-12 21:05:34 +0200`, from folke's own rebase (e.g. [`5caf057`](https://github.com/folke/which-key.nvim/commit/5caf057b3a204a94d53b4b0200ce915463b4a922)).

## Not Checked

- Force-pushes before 2023-07-28: github.com returned HTTP 429 on later activity pages, not retried.
- Commit signatures: `gpg` isn't installed.
- Reusable workflows in [folke/github](https://github.com/folke/github) used by `.github/workflows/`: CI only, never run on the user's machine.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-push count | 150 | ~31 | 870 | 150. Judge merged all saved activity pages: 150 unique `force_push` events. w3 counted repeated pages, w2 missed pages |
| Human force-pushes | 1 by folke on `v3` | Bot only | Bot only | w1 is right: 1 by folke on `v3`, benign amend |
| Oldest force-push seen | 2023-07-28 | 2024-07-20 | 2024-07-20 | 2023-07-28, in w1's pages |
| Review date | 2026-12-14 | 2025-10-28 | 2026-12-14 | 2026-12-14. w2 used the tip commit date |

## Sources

- Repo: https://github.com/folke/which-key.nvim
- Force-pushes: https://github.com/folke/which-key.nvim/activity?activity_type=force_push
- Owner repos: https://github.com/folke?tab=repositories
- Commits: [`3aab214`](https://github.com/folke/which-key.nvim/commit/3aab2147e74890957785941f0c1ad87d0a44c15a), [`45786cc`](https://github.com/folke/which-key.nvim/commit/45786ccdf666bcc1aaa5fb41d34b748ab70b8f33), [`03a0088`](https://github.com/folke/which-key.nvim/commit/03a00881c9b568c3a26d0b48ca367fc3bbabf2e2), [`5caf057`](https://github.com/folke/which-key.nvim/commit/5caf057b3a204a94d53b4b0200ce915463b4a922)
- Files: [`tests/minit.lua`](https://github.com/folke/which-key.nvim/blob/3aab2147e74890957785941f0c1ad87d0a44c15a/tests/minit.lua), [`plugin/which-key.lua`](https://github.com/folke/which-key.nvim/blob/3aab2147e74890957785941f0c1ad87d0a44c15a/plugin/which-key.lua)
