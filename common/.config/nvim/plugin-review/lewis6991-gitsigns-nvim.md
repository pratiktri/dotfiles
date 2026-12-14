# lewis6991/gitsigns.nvim

Reviewed 2026-12-14 at [`18afa45`](https://github.com/lewis6991/gitsigns.nvim/commit/18afa45c4ca6dc8aaf6dacaca7559fc5c290cb48) on `main`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), Kimi K3.1 Pro (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: same owner since 2020, no force-push to `main`, no loader files or hidden code in any commit, and the plugin only runs `git`, an opt-in `gh` and a Windows-only `cygpath`.

| Check | Result |
| --- | --- |
| Owner and repo | Same owner (`lewis6991`) since 2020-10, not a fork, no redirect |
| Owner's other repos | No push burst. Updates spread over days and weeks |
| Force-pushes | 990 events back to 2024-06, none on `main`. 643 are the release-please bot branch |
| History signatures | No loader files, hidden whitespace code, `folderOpen`, `_0x` names or Ethereum addresses in 1647 commits |
| Files outside Lua | CI scripts in `.github/scripts/`, a dev `Makefile`, JSON configs, docs |
| Risky calls | 1 `vim.system` wrapper (`git`, `gh`, `cygpath`), 1 `systemlist` for `git rev-parse`, 2 `loadstring` on own bytecode |
| Downloads | None from plugin code. No `build` key in our spec |

## Findings

No red flags. Notes:

### Force-pushes are routine

- w2 listed 990 force-push events (2024-06-05 to 2026-12-14). The judge counted refs in w2's `force-events.jsonl`: 0 on `refs/heads/main`.
- 643 are `release-please--branches--main` refreshes by `gitsigns-bot[bot]`, as in [`release-please.yml`](https://github.com/lewis6991/gitsigns.nvim/blob/18afa45c4ca6dc8aaf6dacaca7559fc5c290cb48/.github/workflows/release-please.yml).
- The rest are feature branches, e.g. `fix/emmylsfixes2` (38), `feat/blame` (15).
- w3: the [`ref=main` force-push filter](https://github.com/lewis6991/gitsigns.nvim/activity?ref=main&activity_type=force_push) returned 0 entries.
- The latest bot rewrite [`f7b6946`..`699345e`](https://github.com/lewis6991/gitsigns.nvim/compare/f7b6946557f08e63d93e9a08f1df7aa5a6ead129...699345e889de9bf843eff83b3ce1473b84ac9fef) only changes the version in `doc/gitsigns.txt` (w2).

### Commit metadata

- Author and committer zones that differ with equal timestamps are GitHub web merges, e.g. [`ec4742a`](https://github.com/lewis6991/gitsigns.nvim/commit/ec4742a7eebf68bec663041d359b95637242b5c3) (w1, w3).
- Committer dates weeks after author dates are contributor PRs rebased at merge, e.g. [`166c031`](https://github.com/lewis6991/gitsigns.nvim/commit/166c03131e6a3528f692dd89f37668d991f17baa): `lua/gitsigns/git.lua` and its test (w1, w3).

### Process calls

- All `vim.system` use goes through [`system.lua`](https://github.com/lewis6991/gitsigns.nvim/blob/18afa45c4ca6dc8aaf6dacaca7559fc5c290cb48/lua/gitsigns/system.lua). The judge's `git grep` found 4 callers: `git/cmd.lua`, `git/version.lua`, `gh.lua`, `util.lua`.
- `gh` runs only with the `gh` option, `default = false` in [`config.lua:822`](https://github.com/lewis6991/gitsigns.nvim/blob/18afa45c4ca6dc8aaf6dacaca7559fc5c290cb48/lua/gitsigns/config.lua#L822). Our spec doesn't set it.
- [`cli/completion.lua:57`](https://github.com/lewis6991/gitsigns.nvim/blob/18afa45c4ca6dc8aaf6dacaca7559fc5c290cb48/lua/gitsigns/cli/completion.lua#L57) runs `git rev-parse` via `vim.fn.systemlist` for ref completion.
- [`diff_int.lua:26-29`](https://github.com/lewis6991/gitsigns.nvim/blob/18afa45c4ca6dc8aaf6dacaca7559fc5c290cb48/lua/gitsigns/diff_int.lua#L26-L29): `loadstring` on `string.dump` of local functions, for a `uv.new_work` thread. Checked by the judge. Fact: no external input.

### Dev-only downloads

- [`install-native-luarocks.ps1`](https://github.com/lewis6991/gitsigns.nvim/blob/18afa45c4ca6dc8aaf6dacaca7559fc5c290cb48/.github/scripts/install-native-luarocks.ps1) fetches luarocks `v3.8.0` from GitHub for Windows CI (w3).
- The [`Makefile`](https://github.com/lewis6991/gitsigns.nvim/blob/18afa45c4ca6dc8aaf6dacaca7559fc5c290cb48/Makefile) fetches pinned dev tools. lazy.nvim doesn't run it.

## Not Checked

- Force-push events before 2024-06-05: github.com returned 429 to w2. w3's `ref=main` filter covered `main` in full.
- Per-event diffs for most of the 990 force-pushes. Only the newest bot and maintainer rewrites were diffed (w2).
- Commit signatures: recent commits are unsigned, the repo's usual state.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-push coverage | First page, 30+ | 990 events to 2024-06 | First page, plus `ref=main` filter: 0 | No `main` force-push. Judge confirmed 0 `main` refs in w2's data |
| Files outside Lua | CI shell/PowerShell scripts | "None suspicious" | CI scripts and dev `Makefile` | All 3 consistent. CI and dev only |
| `loadstring` | Self-contained | Inference, high | Own functions | Judge read the code: fact, own bytecode |

## Sources

- [Repository](https://github.com/lewis6991/gitsigns.nvim) and [reviewed commit](https://github.com/lewis6991/gitsigns.nvim/commit/18afa45c4ca6dc8aaf6dacaca7559fc5c290cb48)
- [Force-push activity](https://github.com/lewis6991/gitsigns.nvim/activity?activity_type=force_push) and [`main` only](https://github.com/lewis6991/gitsigns.nvim/activity?ref=main&activity_type=force_push)
- [All activity](https://github.com/lewis6991/gitsigns.nvim/activity)
- [Owner repositories](https://github.com/lewis6991?tab=repositories)
- Commits: [`166c031`](https://github.com/lewis6991/gitsigns.nvim/commit/166c03131e6a3528f692dd89f37668d991f17baa), [`ec4742a`](https://github.com/lewis6991/gitsigns.nvim/commit/ec4742a7eebf68bec663041d359b95637242b5c3), [`699345e`](https://github.com/lewis6991/gitsigns.nvim/commit/699345e889de9bf843eff83b3ce1473b84ac9fef)
- Bare clones under `/tmp/plugin-review/lewis6991-gitsigns-nvim/` (`git grep`, `git log --all`)
