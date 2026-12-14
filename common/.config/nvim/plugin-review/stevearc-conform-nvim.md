# stevearc/conform.nvim

Reviewed 2026-12-13 at [`d016443`](https://github.com/stevearc/conform.nvim/commit/d016443b1275c990cb7b278777e1129ee403191f) on `master`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), Kimi K3.1 Pro (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: no loader files, hidden code or network calls in any commit, and the only `master` rewrites are a message-only amend in 2025 and setup on the repo's first day in 2023.

| Check | Result |
| --- | --- |
| Owner and repo | `stevearc` since the 2023-08-24 first commit, not a fork, no redirect |
| Force-pushes | 450 events. 8 on `master`: 7 on 2023-08-25, 1 message-only amend in 2025. The rest on bot or feature branches |
| History signatures | No loader files, `folderOpen`, obfuscation or ETH addresses. Long whitespace only in `README.md` tables |
| Files outside Lua | Doc scripts `scripts/*.py`, fixture `tests/injected/inline.ts`, CI shell scripts |
| Risky calls | `vim.system` in `runner.lua` runs the configured formatter. `csharpier.lua` runs `dotnet csharpier --version` |
| Downloads | None in plugin code. CI and test scripts clone test dependencies |

## Findings

No red flags. Checked points:

### `master` rewrite in 2025

- [`0ff9978`](https://github.com/stevearc/conform.nvim/commit/0ff997849de53123b643ed9c827a7ea8b492861b) -> [`2dae543`](https://github.com/stevearc/conform.nvim/commit/2dae54343f3c3fe31b3058188684dcd903e9d00f), on [PR #695](https://github.com/stevearc/conform.nvim/pull/695), pushed by `stevearc`.
- Judge check: both commits have tree `488196dd` and parent `8217fb2`.
- Only the commit message changed (w3: the `BREAKING-CHANGE:` footer was removed).
- **Inference** (high confidence): an amend so that `release-please` would not bump the major version.

### `master` force-pushes on 2023-08-25

- 7 events on the repo's first day, ending at [`eb5987e`](https://github.com/stevearc/conform.nvim/commit/eb5987e9dd40ce1e27c9c07e41d09571f1bd876e) "feat: first working version".
- Judge check: the saved activity pages hold 450 events, 7 `master` events on the last page and 1 on page 3, and the last page has `hasNextPage: false`.

### Long whitespace

- `git log --all -G '[ \t]{200,}\S'` finds [`ee4d0a6`](https://github.com/stevearc/conform.nvim/commit/ee4d0a64c0548e20db6f6924c3348bf9a63e367b), [`da5b940`](https://github.com/stevearc/conform.nvim/commit/da5b9402bc3d114c93bc49bcbb4bf3e5c6c14527) and [`c3028b3`](https://github.com/stevearc/conform.nvim/commit/c3028b327bc44335cc2b5c3014cd6d5c12a54ee4).
- Judge check: all 3 touch only `README.md`. The lines are markdown table padding.

### Process calls at the tip

- [`runner.lua:422`](https://github.com/stevearc/conform.nvim/blob/d016443b1275c990cb7b278777e1129ee403191f/lua/conform/runner.lua#L422) passes `vim.system` to run the formatter, which is the plugin's purpose.
- [`csharpier.lua:11`](https://github.com/stevearc/conform.nvim/blob/d016443b1275c990cb7b278777e1129ee403191f/lua/conform/formatters/csharpier.lua#L11) runs `dotnet csharpier --version`.
- Judge check: no `jobstart`, `io.popen`, `os.execute`, `loadstring`, `dofile`, `uv.spawn`, `curl` or `wget` in Lua files.
- [`plugin/conform.lua`](https://github.com/stevearc/conform.nvim/blob/d016443b1275c990cb7b278777e1129ee403191f/plugin/conform.lua) only creates `:ConformInfo`.
- The `url` fields in formatter definitions are docs links, not requests.

### Owner activity burst

- 4 of the owner's repos were updated on 2026-12-13 within about 18 minutes: overseer.nvim, oil.nvim, nvim_doc_tools and conform.nvim.
- w2 and w3 read the tip commits, e.g. [oil `4111fbe`](https://github.com/stevearc/oil.nvim/commit/4111fbea7a68b1f64527f3e531f78be895b286ee) and [nvim_doc_tools `7df1976`](https://github.com/stevearc/nvim_doc_tools/commit/7df197616e647462faa19c2e4039d78dd76d5195): ordinary fixes, PR merges and releases.
- **Inference** (high confidence): a maintainer's work session, not a worm burst.

### Side note (not a red flag)

- CI runs on `self-hosted-ubuntu` runners on `pull_request` ([tests.yml](https://github.com/stevearc/conform.nvim/blob/d016443b1275c990cb7b278777e1129ee403191f/.github/workflows/tests.yml)), per w3.
- This is a CI hardening concern for the maintainer and doesn't affect plugin users.

## Not Checked

- Commit signatures: `gpg` isn't installed, so no signature was verified.
- Force-pushes on bot and feature branches: w2 says it diffed all 450, w1 and w3 spot-checked. The judge didn't re-diff them, since the plugin doesn't load those branches.
- The formatters' own code, e.g. prettier or stylua: outside this repo.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-push events | 30, all on `release-please` | 450 | 450 | 450: w1 read only the first page |
| Force-pushes on `master` | None | 8 | 8 | 8, all benign (checked above) |

## Sources

- Repo: https://github.com/stevearc/conform.nvim
- Tip: https://github.com/stevearc/conform.nvim/commit/d016443b1275c990cb7b278777e1129ee403191f
- First commit: https://github.com/stevearc/conform.nvim/commit/100fd00d40423af85c4c7efcf875f8e4ee329f50
- Force-pushes: https://github.com/stevearc/conform.nvim/activity?activity_type=force_push
- Activity: https://github.com/stevearc/conform.nvim/activity
- `master` rewrite: https://github.com/stevearc/conform.nvim/commit/2dae54343f3c3fe31b3058188684dcd903e9d00f and https://github.com/stevearc/conform.nvim/pull/695
- Owner repos: https://github.com/stevearc?tab=repositories&sort=updated
