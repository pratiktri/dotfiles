# nvim-mini/mini.nvim

Reviewed 2026-12-14 at [`074335cd`](https://github.com/nvim-mini/mini.nvim/commit/074335cd1d1877d67b4458c3b6a149bb606bfe75) on `main`.
Judge: Claude Opus 5.5. Investigators: Claude Opus 5.5 (w1), GLM 5.3 Flash (w2), Qwen3.8 27B (w3).

## Verdict

**Clean**: no loader files or hidden code in any commit, every force-push to `main` is a small amend by the maintainer, and the modules this config uses make no exec or network calls.

| Check | Result |
| --- | --- |
| Owner and repo | Same author since 2021. Moved from `echasnovski` to the `nvim-mini` org in 2025-08. Not a fork |
| Force-pushes | 36 on `main` (2023-06 to 2026-10), all by `echasnovski`, all tiny amends. Hundreds more on work branches |
| History signatures | No loader files, whitespace-hidden code, `folderOpen` or Ethereum addresses in any commit |
| Files outside Lua | Maintainer `scripts/*.sh`, `Makefile`, CI YAML, docs, test fixtures |
| Risky calls | `git`, `rg`, `fd` spawns and `loadstring`/`dofile` on user input, all documented. None in `pairs`, `surround`, `statusline` |
| Downloads | None. `mini.deps` clones user-listed plugins with `git` (unused here) |

## Findings

### Force-pushes to `main` are maintainer amends

- w1 and w3 count 36 force-pushes to `main` on the [activity page](https://github.com/nvim-mini/mini.nvim/activity?activity_type=force_push), all by `echasnovski`.
- Judge check of the latest: [`979ca483`](https://github.com/nvim-mini/mini.nvim/commit/979ca483967b5d9cd0dde62215e13f7cc40c0888) -> [`6d5a29e8`](https://github.com/nvim-mini/mini.nvim/commit/6d5a29e86a7352739506c28e0bc50fe214b5216f) (2026-10-30).
    - `979ca483` isn't an ancestor of `main`, `6d5a29e8` is.
    - `git diff --stat` shows 1 line changed in `CHANGELOG.md`.
    - Same author date, committer date 2 minutes later, both `+0200`.
- Judge check of [`d35b6bda`](https://github.com/nvim-mini/mini.nvim/commit/d35b6bdac2a6f710afd8afa02a873a9fd0447f61) (2026-03-27): its pre-amend version `d40d94c3` differs only by one removed debug line in `lua/mini/sessions.lua`: `vim.fn.writefile({ 'Hello' }, 'track-vim-cmd', 'a')`.
- [`MAINTAINING.md`](https://github.com/nvim-mini/mini.nvim/blob/074335cd1d1877d67b4458c3b6a149bb606bfe75/MAINTAINING.md) documents "amend to latest commit, and force push".
- **Inference** (high confidence): normal amend workflow, not the worm pattern.

### Repo transfer to the `nvim-mini` org

- `https://github.com/echasnovski/mini.nvim` redirects (301) to `nvim-mini/mini.nvim` (w1, w3).
- Judge check: [`07ab5a4d`](https://github.com/nvim-mini/mini.nvim/commit/07ab5a4dcd6a82ec31426a40f8f7e1fdce442934) "docs!: transfer to GitHub organization" is by `Evgeni Chasnovski <evgeni.chasnovski@gmail.com>`, 2025-08-28 `+0300`, with a `gpgsig` header.
- [`b8a0af52`](https://github.com/nvim-mini/mini.nvim/commit/b8a0af521530f8ee68c738657429eab59de6a2ae) (2026-11-20) later removed mentions of the old hosting.
- Fact. Same maintainer before and after.

### Removed Python benchmark script (benign)

- Judge check: `benchmarks/starter/make_summary.py` existed from [`bd579188`](https://github.com/nvim-mini/mini.nvim/commit/bd579188) (2021-11-16) to [`512a92c3`](https://github.com/nvim-mini/mini.nvim/commit/512a92c3) (2026-06-23).
- It summarises benchmark CSV files with `csv` and `statistics`. No network or exec.
- Not in the tree at the reviewed tip. Fact.

### Code that runs

- No `plugin/`, `ftdetect/` or `after/` at the root. Nothing loads until `require('mini.<module>')` (w1, w2, judge `git ls-tree`).
- Judge check: `git grep` for `spawn|system|jobstart|loadstring|dofile|curl|wget|io.popen|os.execute|http` in `pairs.lua`, `surround.lua`, `statusline.lua` finds only URLs in comments.
- Other modules spawn `git` (`git`, `diff`, `extra`, `deps`), `rg`/`fd` (`pick`), and evaluate user expressions or stored files (`align`, `operators`, `snippets`, `sessions`, `visits`). All documented (w1, w2, w3).

## Not Checked

- PGP signature validity: `gpg` isn't installed. Judge check: 2272 of 2324 commits on `main` carry a `gpgsig` header. w2's `%G?` = `N` only reflects the missing `gpg`.
- Force-pushes before 2023-03: the activity page ends there.
- Standalone `mini.*` repos weren't cloned. Their 2026-11-20 push burst was only matched to `scripts/dual_push.sh` by timing (w1).

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-pushes on `main` | 36 | None in sampled events | 36 | w1 and w3 are right: `979ca483` -> `6d5a29e8` is a rewrite of `main`. w2 sampled only the first page. |
| Transfer date | 2025-08 | Not stated | Nov 2026 | 2025-08-28 per `07ab5a4d`. 2026-11 is the later README cleanup `b8a0af52`. |
| Org push burst | Burst on 2026-11-20, explained by dual sync | No cluster | Not measurable | No harm either way: the burst follows `b8a0af52` and matches the documented sync scripts. |
| Signatures | 2272 of 2324 have `gpgsig` | All `N` | Not checked | Headers present (judge count). Validity unchecked. |

## Sources

- Repo: https://github.com/nvim-mini/mini.nvim
- Old URL: https://github.com/echasnovski/mini.nvim
- Force-pushes: https://github.com/nvim-mini/mini.nvim/activity?activity_type=force_push
- Org repos: https://github.com/orgs/nvim-mini/repositories
- Commits: [`074335cd`](https://github.com/nvim-mini/mini.nvim/commit/074335cd1d1877d67b4458c3b6a149bb606bfe75), [`6d5a29e8`](https://github.com/nvim-mini/mini.nvim/commit/6d5a29e86a7352739506c28e0bc50fe214b5216f), [`d35b6bda`](https://github.com/nvim-mini/mini.nvim/commit/d35b6bdac2a6f710afd8afa02a873a9fd0447f61), [`07ab5a4d`](https://github.com/nvim-mini/mini.nvim/commit/07ab5a4dcd6a82ec31426a40f8f7e1fdce442934), [`b8a0af52`](https://github.com/nvim-mini/mini.nvim/commit/b8a0af521530f8ee68c738657429eab59de6a2ae)
- Files: [`MAINTAINING.md`](https://github.com/nvim-mini/mini.nvim/blob/074335cd1d1877d67b4458c3b6a149bb606bfe75/MAINTAINING.md), [`scripts/`](https://github.com/nvim-mini/mini.nvim/tree/074335cd1d1877d67b4458c3b6a149bb606bfe75/scripts)
