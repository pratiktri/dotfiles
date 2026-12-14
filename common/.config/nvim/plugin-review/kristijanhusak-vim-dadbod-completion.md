# kristijanhusak/vim-dadbod-completion

Reviewed 2026-12-14 at [`8c65c6b`](https://github.com/kristijanhusak/vim-dadbod-completion/commit/8c65c6b02e8434e5360fc78097e489c05e899697) on `master`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), DeepSeek V4.1 Flash (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: no red flags in history or at the tip, and the one force-push (2024) only changed a README line.

| Check | Result |
| --- | --- |
| Owner and repo | Same owner, not a fork, no redirect |
| Force-pushes | 1, on 2024-05-15, README.md only |
| History signatures | No loader files, hidden whitespace code or `folderOpen` in any of the 162 commits |
| Files outside Lua | coc, ddc and deoplete source adapters, `package.json` has empty `scripts` |
| Risky calls | 1 `jobstart` that runs the DB CLI picked by vim-dadbod |
| Downloads | None |

## Findings

### Force-push of 2024-05-15 (benign)

- The [force-push activity page](https://github.com/kristijanhusak/vim-dadbod-completion/activity?activity_type=force_push) lists [`ff50666`](https://github.com/kristijanhusak/vim-dadbod-completion/commit/ff5066634260d61fbda5345da9b31ac3c802c013) -> [`5d5ad19`](https://github.com/kristijanhusak/vim-dadbod-completion/commit/5d5ad196fcde223509d7dabbade0148f7884c5e3).
- `git merge-base --is-ancestor ff50666 5d5ad19` returns exit 1, so history was rewritten.
- Both commits have parent `c920cb0` and author date 2024-05-15 12:53:50 +0200.
- The committer date moved to 12:59:13 +0200, same zone: an ordinary amend.
- `git diff --stat ff50666 5d5ad19`: `README.md | 4 +++-` only (video link turned into a thumbnail).
- Fact. Not a red flag.

### Rebased PR commits with a zone change (benign)

- [`1d89065`](https://github.com/kristijanhusak/vim-dadbod-completion/commit/1d89065) and [`efe7f10`](https://github.com/kristijanhusak/vim-dadbod-completion/commit/efe7f10) by Taras Kopets: authored 2023-03-04 +0000, committed 2024-07-29 +0100.
- Merged through [PR #69](https://github.com/kristijanhusak/vim-dadbod-completion/pull/69) (`c3ab458`).
- They touch only `reserved_keywords.vim`, `vim_dadbod_completion.vim` (6 lines) and the docs.
- The worm pattern has equal or near-equal timestamps. These are 17 months apart.
- **Inference**, high confidence: the contributor rebased their own PR branch, and the zone change is UK daylight saving time.

### Latest commit from a -0700 contributor (benign)

- [`f403263`](https://github.com/kristijanhusak/vim-dadbod-completion/commit/f40326324aa3ef4afb272ca0f0179ab1fabd652d) by bytebeast, 2026-10-24 -0700, merged by the owner in [PR #93](https://github.com/kristijanhusak/vim-dadbod-completion/pull/93) as `8c65c6b`.
- The diff only adds a `type(...) == 'function'` guard in [`after/plugin/vim_dadbod_completion.lua`](https://github.com/kristijanhusak/vim-dadbod-completion/blob/8c65c6b02e8434e5360fc78097e489c05e899697/after/plugin/vim_dadbod_completion.lua).
- `cat -A` on the diff shows no hidden whitespace.
- Fact.

### Files outside Lua and risky calls

- [`package.json`](https://github.com/kristijanhusak/vim-dadbod-completion/blob/8c65c6b02e8434e5360fc78097e489c05e899697/package.json) is the `coc-db` manifest with `"scripts": {}`.
- [`src/index.js`](https://github.com/kristijanhusak/vim-dadbod-completion/blob/8c65c6b02e8434e5360fc78097e489c05e899697/src/index.js) requires only `coc.nvim` and `path`.
- The [deoplete source](https://github.com/kristijanhusak/vim-dadbod-completion/blob/8c65c6b02e8434e5360fc78097e489c05e899697/rplugin/python3/deoplete/source/vim_dadbod_completion.py) imports only `.base`.
- The [ddc source](https://github.com/kristijanhusak/vim-dadbod-completion/blob/8c65c6b02e8434e5360fc78097e489c05e899697/denops/@ddc-sources/dadbod-completion.ts) is the standard denops layout.
- The step-4 grep matches only [`job.vim:39`](https://github.com/kristijanhusak/vim-dadbod-completion/blob/8c65c6b02e8434e5360fc78097e489c05e899697/autoload/vim_dadbod_completion/job.vim#L39) (`jobstart`).
    - Its command comes from vim-dadbod's `db#adapter#dispatch`, to fetch tables and columns.
- No obfuscator names, Ethereum addresses or worm entries in `.gitignore` at the tip.

## Not Checked

- Push records from the repo events feed: the feed holds only 3 non-push events, and the GitHub API is now off limits.
- Force-push history comes from the activity page cached by w2 and w3. It may not list entries older than its window.
- The activity page wasn't fetched again for this judgement.
- The owner's other repos weren't checked again. w3 found no burst of pushes from 2026-11-17 to 2026-12-11.
- Commit signatures: `gpg` isn't installed.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-pushes | Not checked | 1, README only | 1, README only | 1, README only (checked with `merge-base` and `diff --stat`) |
| Committer zone differs from author | 2 Taras commits, benign | None | 2 Taras commits, benign | w2 is wrong: `1d89065` and `efe7f10` differ, benign |

## Sources

- Repo: https://github.com/kristijanhusak/vim-dadbod-completion
- Force-pushes: https://github.com/kristijanhusak/vim-dadbod-completion/activity?activity_type=force_push
- Activity: https://github.com/kristijanhusak/vim-dadbod-completion/activity
- Commits: [`8c65c6b`](https://github.com/kristijanhusak/vim-dadbod-completion/commit/8c65c6b02e8434e5360fc78097e489c05e899697), [`f403263`](https://github.com/kristijanhusak/vim-dadbod-completion/commit/f40326324aa3ef4afb272ca0f0179ab1fabd652d), [`5d5ad19`](https://github.com/kristijanhusak/vim-dadbod-completion/commit/5d5ad196fcde223509d7dabbade0148f7884c5e3), [`ff50666`](https://github.com/kristijanhusak/vim-dadbod-completion/commit/ff5066634260d61fbda5345da9b31ac3c802c013), [`c3ab458`](https://github.com/kristijanhusak/vim-dadbod-completion/commit/c3ab458fb7c94c2fc4baae4e2cd5601eec9d27bc)
- PRs: [#69](https://github.com/kristijanhusak/vim-dadbod-completion/pull/69), [#93](https://github.com/kristijanhusak/vim-dadbod-completion/pull/93)
