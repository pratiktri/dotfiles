# windwp/nvim-ts-autotag

Reviewed 2026-12-13 at [`d7220b5`](https://github.com/windwp/nvim-ts-autotag/commit/d7220b55e16ed3c04e88086256def5d282429493) on `main`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), Kimi K3.1 Pro (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: the plugin code only handles treesitter tags, and nothing in history matches a worm pattern. The 3 force-pushes in 2024 changed no plugin code.

| Check | Result |
| --- | --- |
| Owner and repo | Account `windwp` since 2014, repo since 2021-03-08, not a fork, not archived |
| Force-pushes | 3 in all history, all in 2024, none of them harmful |
| History signatures | No loader files, hidden whitespace code, `_0x` names or Ethereum addresses in any commit |
| Files outside Lua | `sample/` test fixtures, CI workflow, `Makefile`, `.editorconfig`, `plugin/nvim-ts-autotag.vim` |
| Risky calls | None in `lua/` or `plugin/`. 1 `git clone` in [`tests/minimal_init.lua`](https://github.com/windwp/nvim-ts-autotag/blob/d7220b55e16ed3c04e88086256def5d282429493/tests/minimal_init.lua#L19-L42) |
| Downloads | None from plugin code. Only tests and CI download anything |

## Findings

### Force-pushes in 2024 (harmless)

The [force-push activity page](https://github.com/windwp/nvim-ts-autotag/activity?activity_type=force_push) is complete (`hasNextPage: false` in the cached page):

| Pushed | Ref | Before -> after | Change |
| --- | --- | --- | --- |
| 2024-06-10 | `main` | [`9bdf957`](https://github.com/windwp/nvim-ts-autotag/commit/9bdf95732495097438df9b1c25f9766daf2105aa) -> [`b873197`](https://github.com/windwp/nvim-ts-autotag/commit/b873197cc503a4f3321c9f39780b1d21a98ff940) | Removes 4 lines (`make lint` step) from `.github/workflows/ci.yml` |
| 2024-06-10 | `main` | [`78e7cf7`](https://github.com/windwp/nvim-ts-autotag/commit/78e7cf70d777f9a3391e2c552ba5a8cef75d9227) -> [`e050642`](https://github.com/windwp/nvim-ts-autotag/commit/e0506426a47b425cd7670654080e170f49e43845) | Empty diff (same tree) |
| 2024-07-16 | `feat/elixir-support` | [`e419d8c`](https://github.com/windwp/nvim-ts-autotag/commit/e419d8ca70e4d697f672e017ddbe905defa80047) -> [`31446da`](https://github.com/windwp/nvim-ts-autotag/commit/31446da3750674d70d71fada51631ae88dbce7c8) | Empty diff (same tree) |

- Judge check: `git diff` of each pair gives the changes above.
- None of them adds files, and none matches the navbuddy pattern of repeated rewrites that add loaders.

### Tip commit timezone mismatch (normal)

- The tip [`d7220b5`](https://github.com/windwp/nvim-ts-autotag/commit/d7220b55e16ed3c04e88086256def5d282429493) has author zone `+0100` and committer zone `+0700`, at the same instant.
- It is GitHub's squash-merge of [PR #265](https://github.com/windwp/nvim-ts-autotag/pull/265), with a GitHub signature. It adds 12 lines of OCaml MLX tag config.
- **Inference** (high confidence): this is normal web-merge metadata, not a rewritten commit.

### Late merges (normal)

- [`8e1c0a3`](https://github.com/windwp/nvim-ts-autotag/commit/8e1c0a389f20bf7f5b0dd0e00306c1247bda2595) was authored 2025-11-24 and merged 2026-02-04 as [PR #253](https://github.com/windwp/nvim-ts-autotag/pull/253).
- [`578eef4`](https://github.com/windwp/nvim-ts-autotag/commit/578eef470c94ba967d6e89591b553d60c22e926a) was authored 2025-12-16 and merged 2026-01-20 as [PR #254](https://github.com/windwp/nvim-ts-autotag/pull/254).
- Both are small config changes, merged by windwp from long-open PRs.

## Not Checked

- The repo events API only reaches back to 2026-11-13. The activity page covered pushes older than that.
- [Owner events](https://api.github.com/users/windwp/events/public) returned `[]`, so there was no data to look for bursts of pushes across the owner's other repos.
- Test and CI dependencies (plenary, nvim-treesitter, tree-sitter-rescript) were not reviewed. Neovim does not load them in normal use.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-pushes | Could not check, activity page empty | 2 on `main`, 1 on a branch, harmless | 3, harmless, list complete | w2/w3: the cached activity page lists 3, `hasNextPage: false` |
| Owner since | 2014 | Not given | 2021-03-08 | Both correct: 2014 is when the account was created, 2021-03-08 when the repo was |

## Sources

- [Repo](https://github.com/windwp/nvim-ts-autotag) and [repo API](https://api.github.com/repos/windwp/nvim-ts-autotag)
- [Activity](https://github.com/windwp/nvim-ts-autotag/activity) and [force-push activity](https://github.com/windwp/nvim-ts-autotag/activity?activity_type=force_push)
- [Repo events](https://api.github.com/repos/windwp/nvim-ts-autotag/events?per_page=100) and [owner events](https://api.github.com/users/windwp/events/public?per_page=100)
- [Tip commit](https://github.com/windwp/nvim-ts-autotag/commit/d7220b55e16ed3c04e88086256def5d282429493), [PR #265](https://github.com/windwp/nvim-ts-autotag/pull/265), [PR #253](https://github.com/windwp/nvim-ts-autotag/pull/253), [PR #254](https://github.com/windwp/nvim-ts-autotag/pull/254)
- Judge checks were run against the w3 bare clone at tip `d7220b5`: force-push diffs, files added across all history, `.gitignore` history, a runtime grep for process and network calls, and a signature grep over all commits.
