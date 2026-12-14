# folke/noice.nvim

Reviewed 2026-12-14 at [`7bfd942`](https://github.com/folke/noice.nvim/commit/7bfd942445fb63089b59f97ca487d605e715f155) on `main`.
Judge: Claude Opus 5.5. Investigators: w1 (Claude Opus 5.5), w2 (GLM 5.3 Flash), w3 (Qwen3.8 27B).

## Verdict

**Clean**: no red flags in any of 1348 commits, and the one force-push to `main` (2023) is the maintainer redoing a release to add a small Lua fix.

| Check | Result |
| --- | --- |
| Owner and repo | Same owner (folke) since 2022-09-19, not a fork, no redirect |
| Force-pushes | 1 on `main` (2023-10-24, by `folke`, benign). All others by `github-actions[bot]` on bot branches. |
| History signatures | No loader files, hidden code, `folderOpen` or Ethereum addresses in any commit |
| Files outside Lua | Only `scripts/test` and `.github/` workflows that call `folke/github` |
| Risky calls | 1 `vim.fn.system` (open URI, documented), LuaJIT FFI to Neovim internals (documented hacks) |
| Downloads | None at runtime, no `build` hook. Test harness curls the lazy.nvim bootstrap. |

## Findings

### Force-push to `main` on 2023-10-24 (benign)

- The [force-push activity page](https://github.com/folke/noice.nvim/activity?activity_type=force_push) (page 5) lists `refs/heads/main`, pusher `folke`, at 2023-10-24T08:24:42Z: [`8f1b53a`](https://github.com/folke/noice.nvim/commit/8f1b53ab85f83e0687d0f267085ad781ec240432) -> [`0cca940`](https://github.com/folke/noice.nvim/commit/0cca940561d4b723cb52ba9e4ec239fceb36f146) (w1).
- Judge check: the page's embedded data has exactly 1 `refs/heads/main` event across all 7 pages. The other 190 are on `release-please--*` and `create-pull-request/patch`.
- Judge check: `8f1b53a` is not an ancestor of `main`, `0cca940` is.
- Dropped: `8f1b53a` "chore(main): release 1.16.3 (#627)" and a vimdoc commit, both from `github-actions[bot]` (w1).
- Judge check: `git diff --stat 8f1b53a 0cca940` touches only `CHANGELOG.md`, `doc/noice.nvim.txt`, [`lua/noice/util/ffi.lua`](https://github.com/folke/noice.nvim/blob/7bfd942445fb63089b59f97ca487d605e715f155/lua/noice/util/ffi.lua) (+1) and [`lua/noice/util/hacks.lua`](https://github.com/folke/noice.nvim/blob/7bfd942445fb63089b59f97ca487d605e715f155/lua/noice/util/hacks.lua) (+8).
    - The Lua change declares `setcursor_mayforce` over FFI and calls it in a `draw_cursor()` hack citing [neovim#20793](https://github.com/neovim/neovim/issues/20793).
- `0cca940` is by Folke Lemaitre, author date equals committer date (2023-10-24 10:24 +0200), parent [`1f087c2`](https://github.com/folke/noice.nvim/commit/1f087c2495bbc824b556329eb389dfff8964e5a3).
- The release was redone right after as [`50fc77b`](https://github.com/folke/noice.nvim/commit/50fc77b) "chore(main): release 1.16.3 (#637)".
- **Inference** (high confidence): the maintainer pulled back an early release to add a fix first. No loader files, single push, no re-dated commits.

## Details

- Commit metadata (all refs): no large author-to-committer gaps. Zone mismatches are GitHub squash-merges, plus 2 Shougo Matsushita commits (w1, w2, w3).
    - Judge check: [`6e1e49d`](https://github.com/folke/noice.nvim/commit/6e1e49d257cdad88057d3b855233a74b859210ed) and [`47199eb`](https://github.com/folke/noice.nvim/commit/47199ebc8c3f5a9f2463bf1b690d7109c5b5d33e) are authored by Shougo (2022-10-08, +0900) and committed by Folke the next day. Normal contributor patches.
- Judge check: `git grep` for `vim.fn.system|jobstart|vim.system|io.popen|os.execute|curl|wget` at the tip gives only 2 hits:
    - [`lua/noice/util/init.lua:50`](https://github.com/folke/noice.nvim/blob/7bfd942445fb63089b59f97ca487d605e715f155/lua/noice/util/init.lua#L50): `vim.fn.system(cmd)` in `M.open(uri)`, running `xdg-open`, `open` or `cmd.exe start`. Wired to markdown links in [`config/init.lua:177`](https://github.com/folke/noice.nvim/blob/7bfd942445fb63089b59f97ca487d605e715f155/lua/noice/config/init.lua#L177).
    - [`tests/minit.lua:9`](https://github.com/folke/noice.nvim/blob/7bfd942445fb63089b59f97ca487d605e715f155/tests/minit.lua#L9): `load()` of `curl` of the `folke/lazy.nvim` `main` bootstrap. Test harness only, never loaded by the plugin.
- No `plugin/`, `ftdetect/` or `after/` directory, so code runs only through `require("noice")` (w1).
- `.gitignore` has no worm entries (w1).
- Owner's recently updated repos show only bot pushes to bot branches, no burst on default branches (w1, w2, w3).

## Not Checked

- Commit signatures not verified cryptographically: `gpg` isn't installed. Only `gpgsig` headers were seen (w1).
- Reusable workflows in [folke/github](https://github.com/folke/github) not reviewed. They run on GitHub CI, not on user machines.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-push on `main` | 1, 2023-10-24, benign | None (read only newest 30 events) | Not checked (page unreadable) | w1: confirmed from saved page data and git |
| Shougo commits | Shougo authored, Folke committed | Folke authored, Shougo committed | Contributor PR merges | w1: confirmed with `git log` |

## Sources

- Repo: https://github.com/folke/noice.nvim
- Tip: https://github.com/folke/noice.nvim/commit/7bfd942445fb63089b59f97ca487d605e715f155
- Force-pushes: https://github.com/folke/noice.nvim/activity?activity_type=force_push
- Rewritten commit: https://github.com/folke/noice.nvim/commit/0cca940561d4b723cb52ba9e4ec239fceb36f146
- Dropped commit: https://github.com/folke/noice.nvim/commit/8f1b53ab85f83e0687d0f267085ad781ec240432
- Owner repos: https://github.com/folke?tab=repositories&sort=updated
- Bare clone: `/tmp/plugin-review/folke-noice-nvim/w1/noice.git`
