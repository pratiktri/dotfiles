# tpope/vim-dadbod

Reviewed 2026-12-14 at [`6d1d41d`](https://github.com/tpope/vim-dadbod/commit/6d1d41da4873a445c5605f2005ad2c68c99d8770) on `master`.
Judge: Claude Opus 5.5. Investigators: w1 (Claude Opus 5.5), w2 (GLM 5.3 Flash), w3 (Qwen3.8 27B).

## Verdict

**Clean**: pure Vimscript in the original owner's repo, no force-pushes, no worm signatures in any commit, and its only process calls run the database CLIs it documents.

| Check | Result |
| --- | --- |
| Owner and repo | Original tpope repo since 2018, not a fork, no redirect |
| Force-pushes | None on the activity page (all time) |
| History signatures | No loader files, hidden code or `folderOpen` in any of 184 commits |
| Files outside Lua | None: only `.vim`, docs, `.gitignore`, `.gitattributes`, `.github/FUNDING.yml` |
| Risky calls | `jobstart`/`job_start` for DB CLIs, all documented |
| Downloads | None |

## Findings

None.

Checked details:

- **Repo:**
    - `curl -sI https://github.com/tpope/vim-dadbod` returns `200` with no `location` header (w1, w2).
    - First commit [`1dd0e6e`](https://github.com/tpope/vim-dadbod/commit/1dd0e6e0f79e05d0354f680d145f4ac852da15ab) dates from 2018-03-08 (w2, w3).
    - The [owner's repos](https://github.com/tpope?tab=repositories) show pushes spread over months, no burst (all 3).
- **Push history** (judge re-fetched):
    - The [force-push filter](https://github.com/tpope/vim-dadbod/activity?activity_type=force_push) returns `"items":[],"hasNextPage":false` with `"timePeriod":"all"`.
    - The [activity page](https://github.com/tpope/vim-dadbod/activity) lists 26 events: 12 `push`, 14 `pr_merge`.
- **Commit metadata:**
    - Tip [`6d1d41d`](https://github.com/tpope/vim-dadbod/commit/6d1d41da4873a445c5605f2005ad2c68c99d8770) "Always URL encode "$"": author and committer `Tim Pope <code@tpope.net>`, both `2026-01-06 19:18:27 -0500`.
    - Committer zones `-0700`/`-0800` appear only on GitHub web merges of PRs, e.g. [`a63649c`](https://github.com/tpope/vim-dadbod/commit/a63649c). **Inference** (high confidence): web-UI merges, not rewrites.
    - Long author/committer gaps are contributor PRs merged later, e.g. [`fa31d0f`](https://github.com/tpope/vim-dadbod/commit/fa31d0f).
    - Side branches `async` and `db-object` hold the owner's own older feature work.
- **History signatures** (judge re-ran on w1's clone):
    - `git log --all --diff-filter=A` filter for loader, `.bat`, JS, Python, Gradle and `package.json` files: no match.
    - `git log --all -G '[ \t]{200,}\S'` and `-S folderOpen`: empty.
    - Tip greps for whitespace-hidden code, `_0x` names and 40-hex `0x` addresses: empty.
- **Risky calls** (judge re-ran):
    - [`autoload/db.vim:188`](https://github.com/tpope/vim-dadbod/blob/6d1d41da4873a445c5605f2005ad2c68c99d8770/autoload/db.vim#L188) `jobstart` (Neovim) and [`:220`](https://github.com/tpope/vim-dadbod/blob/6d1d41da4873a445c5605f2005ad2c68c99d8770/autoload/db.vim#L220) `job_start` (Vim) run the argv built by the [adapters](https://github.com/tpope/vim-dadbod/tree/6d1d41da4873a445c5605f2005ad2c68c99d8770/autoload/db/adapter).
    - Adapters call these through `db#systemlist()` to run `mysql`, `psql`, `sqlite3`, `jq` and similar.
    - The interactive console opens via `:Start` or `:!`, documented as `:DB [url]` in [`doc/dadbod.txt`](https://github.com/tpope/vim-dadbod/blob/6d1d41da4873a445c5605f2005ad2c68c99d8770/doc/dadbod.txt).
    - The `eval()` calls resolve variables named on the `:DB` command line, the documented URL-in-a-variable usage (w2, w3).
    - The only `http` strings are `http://tpo.pe/` author links in header comments.
- **Downloads:** none. No `curl`, `wget`, `luaeval`, `libcall` or interpreter bridges.

## Not Checked

- Push events before 2023-04-01: the activity page doesn't go back further.
- Commit signatures: the owner doesn't sign commits, so there is nothing to verify.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Commit count | 184 | 179 | 184 | Both right: 184 on all branches, 179 on `master` |
| Force-push page | Empty | Unreadable by curl | Empty | Empty: judge's fetch shows `"items":[]` for all time |
| `jobstart` count | 1 `jobstart` + 1 `job_start` | ~30 calls | 1 `jobstart` | 1 `jobstart` + 1 `job_start`, the ~30 are `db#systemlist()` call sites |

## Sources

- Repo: https://github.com/tpope/vim-dadbod
- Tip commit: https://github.com/tpope/vim-dadbod/commit/6d1d41da4873a445c5605f2005ad2c68c99d8770
- First commit: https://github.com/tpope/vim-dadbod/commit/1dd0e6e0f79e05d0354f680d145f4ac852da15ab
- Activity: https://github.com/tpope/vim-dadbod/activity
- Force-pushes: https://github.com/tpope/vim-dadbod/activity?activity_type=force_push
- Owner repos: https://github.com/tpope?tab=repositories
