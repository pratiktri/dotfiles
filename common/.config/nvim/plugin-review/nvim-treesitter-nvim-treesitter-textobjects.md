# nvim-treesitter/nvim-treesitter-textobjects

Reviewed 2026-12-14 at [`5c7b026`](https://github.com/nvim-treesitter/nvim-treesitter-textobjects/commit/5c7b0263797dfd1bd6202f2b219f3b53a80b2187) on `main`.
Judge: Claude Opus 5.5. Investigators: Claude Opus 5.5 (w1), GLM 5.3 Flash (w2).

## Verdict

**Clean**: pure Lua and query files with no process, network or eval calls, and no worm signatures in any commit, including commits dropped by force-pushes.

| Check | Result |
| --- | --- |
| Owner and repo | `nvim-treesitter` org since 2020, not a fork, no redirect |
| Force-pushes | 11 on `main`, 2024-04-13 to 2024-09-04, by `clason` and `kiyoon` during the rewrite. None since |
| History signatures | No loader files, hidden whitespace code or `folderOpen` in any commit |
| Files outside Lua | 3 Python test fixtures, `Makefile`, `scripts/ci-install.sh`, 2 workflows. All dev/CI |
| Risky calls | None in plugin code. One URL in a comment |
| Downloads | None at runtime. `Makefile` and CI fetch test tools from GitHub releases |

## Findings

No red flags.

### Force-pushes to `main` in 2024

- The [force-push activity](https://github.com/nvim-treesitter/nvim-treesitter-textobjects/activity?activity_type=force_push) lists 11 pushes to `main`: 10 by `clason`, 1 by `kiyoon`.
- At that time `master` was the default branch and `main` was the rewrite branch.
- `master` was frozen later in [`5ca4aaa`](https://github.com/nvim-treesitter/nvim-treesitter-textobjects/commit/5ca4aaa6efdcc59be46b95a3e876300cfead05ef) ("docs: master is frozen").
- The rewrites touch only `lua/`, `queries/`, `README.md` and `scripts/minimal_init.lua`, plus CI files in one push.
- That push, [`2d88e60`](https://github.com/nvim-treesitter/nvim-treesitter-textobjects/commit/2d88e60e4b999565a236ede7bbac9da35fde22c1) -> [`cd8fd01`](https://github.com/nvim-treesitter/nvim-treesitter-textobjects/commit/cd8fd01677e0cfe9dc2c715f305d653269232c1a), only quotes shell variables and clones nvim-treesitter from GitHub in `lint.yml` (judge re-checked the diff).
- The last push, [`c3f6ad7`](https://github.com/nvim-treesitter/nvim-treesitter-textobjects/commit/c3f6ad78f1e87100a43e7e17572b959514249439) -> [`a34d063`](https://github.com/nvim-treesitter/nvim-treesitter-textobjects/commit/a34d063932adab24234e85f35f5d3529d34c1c4c), has an identical tree.
- w1 found no red flags in the 145 dropped commits reachable from the before-SHAs.
- The other force-pushes are on feature branches, mostly `update-readme` by `github-actions[bot]` (README regeneration PRs).

### Commit metadata

- Tip `5c7b026` is a GitHub web merge: author `+0530`, committer `GitHub` `+0900`, same instant, pushed by `kiyoon`.
- Long author-to-committer gaps are batch rebases by Christian Clason, e.g. [`efc4f06`](https://github.com/nvim-treesitter/nvim-treesitter-textobjects/commit/efc4f06a7906a4449c927a4f6aa2f5579c005574).
- **Inference** (high confidence): the zones and gaps match the maintainers' normal workflow, not the worm.

### Files and calls at the tip

- There is no `plugin/`, `ftdetect/` or `after/` directory, so code loads only through `require`.
- The old `plugin/*.vim` and `plugin/query_predicates.lua` files were trivial and are gone (w2).
- The judge's grep of `*.lua`/`*.vim` for `vim.system`, `jobstart`, `io.popen`, `os.execute`, `loadstring`, `curl` and `wget` found no hits.
- No `.vscode/`, `package.json`, JS or Gradle files. No `_0x` names, 40-hex addresses or long whitespace runs.
- [`Makefile`](https://github.com/nvim-treesitter/nvim-treesitter-textobjects/blob/main/Makefile) and [`scripts/ci-install.sh`](https://github.com/nvim-treesitter/nvim-treesitter-textobjects/blob/main/scripts/ci-install.sh) download Neovim, LuaLS, StyLua and ts_query_ls from GitHub releases. Only `make` or CI runs them, never lazy.nvim.

## Not Checked

- Commit signatures: `gpg` isn't installed.
- Force-pushes older than the activity page history.
- Per-repo push times across the org: w2 couldn't read them. w1 read the org page and saw no burst.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-pushes to `main` | 11 | 4 | - | 11: the judge counted 4 + 2 + 5 on activity pages 1, 3 and 4 |
| Force-push diff content | Lua, queries, docs, CI | Only `.scm` | - | w1: `2d88e60..cd8fd01` touches Lua and CI files |
| Files outside Lua | Fixtures, `Makefile`, CI script, workflows | Only Python fixtures | - | w1: confirmed with `git ls-tree` |
| w3 | - | - | Did not report | Not used |

## Sources

- Repo: https://github.com/nvim-treesitter/nvim-treesitter-textobjects
- Force-pushes: https://github.com/nvim-treesitter/nvim-treesitter-textobjects/activity?activity_type=force_push
- Activity: https://github.com/nvim-treesitter/nvim-treesitter-textobjects/activity
- Org repos: https://github.com/orgs/nvim-treesitter/repositories?sort=updated
- Tip commit: https://github.com/nvim-treesitter/nvim-treesitter-textobjects/commit/5c7b0263797dfd1bd6202f2b219f3b53a80b2187
