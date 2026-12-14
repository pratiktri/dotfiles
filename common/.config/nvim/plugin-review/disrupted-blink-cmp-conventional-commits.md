# disrupted/blink-cmp-conventional-commits

Reviewed 2026-12-14 at [`28f4659`](https://github.com/disrupted/blink-cmp-conventional-commits/commit/28f46593ef5e03ba7525bdf6075be0c56c6ceb55) on `main`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), DeepSeek V4.1 Flash (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: one Lua file, 9 linear commits with no force-push, and the only external call is a documented `git log`.

| Check | Result |
| --- | --- |
| Owner and repo | `disrupted` (Salomon Popp) since 2025-02-18, not a fork |
| Force-pushes | None: activity page has 9 linear pushes, force-push filter is empty |
| History signatures | No loader files, hidden whitespace code, `folderOpen` or Ethereum addresses in any commit |
| Files outside Lua | Only `README.md`, `LICENSE`, `.gitignore` (`doc/tags`), `stylua.toml` |
| Risky calls | 1 `vim.system` running `git log`, documented in the README |
| Downloads | None |

## Findings

### `git log` runs when the module loads

- [`init.lua#L33-L57`](https://github.com/disrupted/blink-cmp-conventional-commits/blob/28f46593ef5e03ba7525bdf6075be0c56c6ceb55/lua/blink-cmp-conventional-commits/init.lua#L33-L57) runs `vim.system({ 'git', 'log', '--no-merges', '--oneline', '-' .. count })`.
- Argument list, no shell. The output is only parsed for `type(scope)` strings, which become completion items.
- Added in [`28f4659`](https://github.com/disrupted/blink-cmp-conventional-commits/commit/28f46593ef5e03ba7525bdf6075be0c56c6ceb55) (PR [#9](https://github.com/disrupted/blink-cmp-conventional-commits/pull/9)). The README documents it and the `scopes = false` option that turns it off.
- The local config sets `opts = {}` (`lua/plugins/completion.lua:124`), so the scan runs in the cwd on first `require`.
- Fact. Local read only, not a risk.

### Committer zone differs from author zone

- 8 of 9 commits have committer `GitHub <noreply@github.com>`, e.g. `28f4659` authored `2026-04-20 12:25:30 +0300`, committed `11:25:30 +0200`.
- Every pair is the same UTC instant, and each activity-page `pushedAt` matches its commit time, e.g. `2026-04-20T09:25:30Z`.
- **Inference** (high confidence): GitHub web squash merges by a maintainer in a European zone, not backdated rewrites.

## Not Checked

- Signatures: all 9 commits carry a `gpgsig` header, but `gpg` and an SSH allowed-signers file aren't set up locally, so they weren't verified. w3 reported `verified: true` from the GitHub API under the older rules.
- PR head branches were not audited. Only the squash results on `main` run.
- The owner's other repos and events before 2026-12-10 weren't checked. w2 and w3 read only the latest public events, with no sign of a worm burst.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-push filter | Needs login, not read | Empty | Empty | Empty: w3's saved `activity?activity_type=force_push` has `"items":[]` |
| Commit types | All non-initial are squash merges | 1 direct push (license) + 7 PR merges | Same as w2 | w2/w3: activity page shows 1 `branch_creation`, 1 `push`, 7 `pr_merge` |

## Sources

- Repo: https://github.com/disrupted/blink-cmp-conventional-commits
- Tip commit: https://github.com/disrupted/blink-cmp-conventional-commits/commit/28f46593ef5e03ba7525bdf6075be0c56c6ceb55
- First commit: https://github.com/disrupted/blink-cmp-conventional-commits/commit/e7ce3ddcc6d4044067d6d77ab41d480202e814ad
- License commit: https://github.com/disrupted/blink-cmp-conventional-commits/commit/e7ec5b86c1859ae8250cdafd6635b249183cdff4
- Activity: https://github.com/disrupted/blink-cmp-conventional-commits/activity
- Force-pushes: https://github.com/disrupted/blink-cmp-conventional-commits/activity?activity_type=force_push
- Bare clone and saved activity pages under `/tmp/plugin-review/disrupted-blink-cmp-conventional-commits/w3/`
