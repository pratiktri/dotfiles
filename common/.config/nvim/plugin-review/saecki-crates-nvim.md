# saecki/crates.nvim

Reviewed 2026-12-14 at [`7039bc1`](https://github.com/saecki/crates.nvim/commit/7039bc1d130e424232a7aa64ceddb170a154ff5b) on `main`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), DeepSeek V4.1 Flash (w2), Claude Opus 5.5 (w3).

The dotfiles spec pins `tag = "stable"`, which points to [`afcd1cc`](https://github.com/saecki/crates.nvim/commit/afcd1cc3eeceb5783676fc8464389b9216a29d05) (`v0.7.1`, 2025-05-28). It is an ancestor of the reviewed `main` history.

## Verdict

**Clean**: no commit carries a loader file or hidden code, every force-push was made by the owner and has benign content, and the only network use is `curl` to crates.io.

| Check | Result |
| --- | --- |
| Owner and repo | Same owner (`saecki`, Tobias Schmitz) since 2021-08-24, not a fork |
| Force-pushes | 65 on the activity page, 2023-03-11 to 2025-08-23, all by `saecki`. 23 hit `main` |
| History signatures | No loader files, whitespace-hidden code or `folderOpen` in any of 651 commits |
| Files outside Lua | Docs, `.github` YAML, `Makefile`, `docgen/` and `scripts/` Lua, 2 doc `.vim` snippets |
| Risky calls | 1 `vim.loop.spawn("curl")` to crates.io, 1 `vim.ui.open` for crate links |
| Downloads | None. `curl` output is JSON, parsed with `vim.json.decode` |

## Findings

### Owner force-pushes (benign)

- The cached [activity page](https://github.com/saecki/crates.nvim/activity?activity_type=force_push) data (`w2/forcepush_all.json`) has 65 entries. The pusher is `saecki` on all of them.
- Example on `main`: [`0f358aa`](https://github.com/saecki/crates.nvim/commit/0f358aabcc867fdf38727f7b931e4948f7241a5b) -> [`ac9fa49`](https://github.com/saecki/crates.nvim/commit/ac9fa498a9edb96dc3056724ff69d5f40b898453) changes only `CONTRIBUTING.md`, by 1 line (re-checked with `git diff --stat`).
- w2 diffed all 104 before/after SHAs and found only changes that match each commit message. w3 checked the 5 most recent rewrites of `main` and found the same.
- The burst pattern looks like the navbuddy worm, but the content doesn't: no rewrite adds or swaps a loader file.
- **Inference**, high confidence: the owner amending and squashing their own work.

### Two 2022 commits with a -0800 committer zone (benign)

- [`6b6b13c`](https://github.com/saecki/crates.nvim/commit/6b6b13cc290c17e27334656780dda2278b93b362) and [`edf3b7a`](https://github.com/saecki/crates.nvim/commit/edf3b7aafa334d72b80d502dcca55b36a5b5ba79): the author zone is `+0100`, the committer zone is `-0800`, and the timestamps are 3 minutes apart (re-checked).
- Both use the owner's usual email. They only touch `lua/crates/{toml,config,diagnostic}.lua` and their Teal twins, and the changes match the commit subjects.
- **Inference**, medium-high confidence: amends made on a machine set to US Pacific time, 4 years before the navbuddy case.

### Outside contributor at the tip (benign)

- [`b8281be`](https://github.com/saecki/crates.nvim/commit/b8281be336498035f9288d6542b2881a7140a9ec) ([#179](https://github.com/saecki/crates.nvim/pull/179)) and [`7039bc1`](https://github.com/saecki/crates.nvim/commit/7039bc1d130e424232a7aa64ceddb170a154ff5b) ([#180](https://github.com/saecki/crates.nvim/pull/180)) are by `Mirko-A`. `saecki` merged both PRs.
- #179 renames a field in `api.lua`. #180 edits the `CI.yml` checkout and auto-commit steps. Neither is in the pinned `stable` tag.

### Network and process calls

- [`lua/crates/api.lua:96`](https://github.com/saecki/crates.nvim/blob/7039bc1d130e424232a7aa64ceddb170a154ff5b/lua/crates/api.lua#L96) spawns `curl`. URLs are built only from `https://crates.io/api/v1` and `https://index.crates.io` ([lines 43-44](https://github.com/saecki/crates.nvim/blob/7039bc1d130e424232a7aa64ceddb170a154ff5b/lua/crates/api.lua#L43-L44)).
- [`lua/crates/util.lua:216`](https://github.com/saecki/crates.nvim/blob/7039bc1d130e424232a7aa64ceddb170a154ff5b/lua/crates/util.lua#L216): `vim.ui.open` runs on user action, for docs.rs, crates.io, lib.rs or the crate's homepage.
- A `git grep` at the tip found no `jobstart`, `vim.system`, `io.popen`, `os.execute`, `fn.system`, `loadstring`, `load(` or `dofile`.

## Not Checked

- Force-pushes before 2023-03-11: the activity page lists none, so any older rewrites couldn't be checked. Reachable history is still covered by the greps.
- The repo and owner events from the API: the investigators fetched them under the old rules, and this judgement doesn't rely on them.
- Commit signatures: `gpg` isn't installed.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-push count | 30 | 65 | 30 (first page only) | 65: the cached JSON has 65 entries, all pushed by `saecki` |
| Force-pushes on `main` | Not counted | 23 | 5 checked | 23 in the JSON. All checked rewrites are benign |
| -0800 commits | Not mentioned | Benign, medium | Benign, high | Benign. The commits re-checked, the confidence is medium-high |

## Sources

- Repo: https://github.com/saecki/crates.nvim
- Stable tag: https://github.com/saecki/crates.nvim/commit/afcd1cc3eeceb5783676fc8464389b9216a29d05
- Force-push activity: https://github.com/saecki/crates.nvim/activity?activity_type=force_push
- PRs: https://github.com/saecki/crates.nvim/pull/179, https://github.com/saecki/crates.nvim/pull/180
- Bare clone: `/tmp/plugin-review/saecki-crates-nvim/w2/crates.nvim.git`
