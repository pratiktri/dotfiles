# folke/trouble.nvim

Reviewed 2026-12-14 at [`2013559`](https://github.com/folke/trouble.nvim/commit/2013559c707ee997a205b29fb21cdde058bb9ad7) on `main`.
Judge: Claude Opus 5.5. Investigators: w1 (Claude Opus 5.5), w2 (GLM 5.3 Flash), w3 (Qwen3.8 27B).

## Verdict

**Clean**: Lua-only plugin by its long-time owner, with no loader files, hidden code, runtime network calls or force-pushes to `main`.

| Check | Result |
| --- | --- |
| Owner and repo | folke since the first commit (2021-04-22), not a fork, no redirect |
| Force-pushes | None to `main`. Bot branches and the EOL `dev` branch only |
| History signatures | No loader files, hidden whitespace code, `folderOpen` or Ethereum addresses in any commit |
| Files outside Lua | Docs, CI, tool config, 2 shell dev scripts (`scripts/docs`, `scripts/test`) |
| Risky calls | 1 `load()` on user-typed `:Trouble` args. 1 `curl` in the test harness |
| Downloads | None from plugin code |

## Findings

No red flags. Notes:

### `load()` in the command parser

- [`lua/trouble/config/parser.lua:71`](https://github.com/folke/trouble.nvim/blob/2013559c707ee997a205b29fb21cdde058bb9ad7/lua/trouble/config/parser.lua#L71): `load(code, "trouble", "t", env)`.
- The code is built from the user's own `:Trouble` command options (e.g. `filter.buf=0`).
- Fact: local user input only. Judge confirmed it is the only `load()` call in `lua/`.

### `curl` bootstrap in tests

- [`tests/minit.lua:9`](https://github.com/folke/trouble.nvim/blob/2013559c707ee997a205b29fb21cdde058bb9ad7/tests/minit.lua#L9) fetches `folke/lazy.nvim` `bootstrap.lua` from `raw.githubusercontent.com` and `load()`s it.
- Only a fallback when `~/projects/lazy.nvim` is missing, reached via `nvim -l` from [`scripts/test`](https://github.com/folke/trouble.nvim/blob/2013559c707ee997a205b29fb21cdde058bb9ad7/scripts/test).
- Fact: not on the runtime path, never run in normal use. Unpinned (`main`), but from the same owner.

### `dev` branch force-pushes

- 6 force-pushes to `dev`, all by `folke`, 2023-10-23 to 2024-05-30 (activity page 4).
- Latest, `fd9cad8` -> `295608e`: judge's `git diff --stat` shows only 2 v3 issue templates and 1 vimdoc line.
- `dev` was retired in [`8a0394c`](https://github.com/folke/trouble.nvim/commit/8a0394c) "fix!: dev branch is EOL. Please use main".
- Bot branches (`release-please--*`, `create-pull-request/patch`) are rewritten by `github-actions[bot]`. w3 diffed 30 of these rewrites: plugin files only.

### v3 rebase on `main`

- Judge count: 211 commits on `main` share committer date `2024-05-30T14:26:18+02:00`, with older author dates.
- This is the v3 branch merged into `main` ([`1b362b8`](https://github.com/folke/trouble.nvim/commit/1b362b861eacb9b2367ce92129fad86352707311) "Trouble v3 is now merged in main") and released as [`971ad92`](https://github.com/folke/trouble.nvim/commit/971ad925ff6fdb57950d7c5d4c5d65e2cdbaecec) (3.0.0).
- **Inference**, high confidence: normal maintainer rebase, not a worm rewrite. No suspicious files were added in any commit (judge scan below).

### Historic non-Lua files

- Every file ever added outside `lua/`, `doc/`, `docs/`, `tests/`, `.docs/`, `media/` is docs, CI, tool config or a dev script.
- Oddest: `t.lua` (a 5-line scratch file, [`fd8ec33`](https://github.com/folke/trouble.nvim/commit/fd8ec33), 2021) and `.nvim.lsp.json` (LSP config, [`639e31d`](https://github.com/folke/trouble.nvim/commit/639e31d), 2021). Both harmless.
- `.docs/cache/nvim/luac/*.luac` was committed by docs CI in mid-2024 and removed in [`d1eb3d6`](https://github.com/folke/trouble.nvim/commit/d1eb3d6) (w1). **Inference**, high confidence: CI artefact.

## Not Checked

- Commit signatures: `gpg` not installed.
- Reusable workflows in `folke/github`: outside this repo, run only on GitHub.
- Owner's repositories beyond the first page of the repositories tab.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-push coverage | Pages 1-5, incl. 6 on `dev` | "8 on bot branches only" | 30 events, older pages "need the API" | w1 correct: `dev` pushes are on page 4, by `folke`, benign |
| Rebased `main` commits | 318 | not counted | 184 | 211 share the exact committer timestamp. Count depends on the threshold. Same single v3 rebase |

## Sources

- Repo: https://github.com/folke/trouble.nvim
- Tip: https://github.com/folke/trouble.nvim/commit/2013559c707ee997a205b29fb21cdde058bb9ad7
- Force-pushes: https://github.com/folke/trouble.nvim/activity?activity_type=force_push
- Pushes: https://github.com/folke/trouble.nvim/activity
- Owner repos: https://github.com/folke?tab=repositories
- v3 merge: https://github.com/folke/trouble.nvim/commit/1b362b861eacb9b2367ce92129fad86352707311
- Release 3.0.0: https://github.com/folke/trouble.nvim/commit/971ad925ff6fdb57950d7c5d4c5d65e2cdbaecec
- Bare clones: `/tmp/plugin-review/folke-trouble-nvim/{w1,w2,w3}`
