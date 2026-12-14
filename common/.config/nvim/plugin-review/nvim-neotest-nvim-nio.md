# nvim-neotest/nvim-nio

Reviewed 2026-12-14 at [`edcc181`](https://github.com/nvim-neotest/nvim-nio/commit/edcc181a875301dd21840189aa2f2f9ad69fc172) on `master`.
Judge: Claude Opus 5.5. Investigators: w1 (GLM 5.3 Flash), w2 (DeepSeek V4.1 Flash), w3 (Claude Opus 5.5).

## Verdict

**Clean**: the plugin is a Lua async library with no network code, no loader files or hidden code in any commit, and `master` was never force-pushed.

| Check | Result |
| --- | --- |
| Owner and repo | Owned by the `nvim-neotest` org since 2023-12-20 and maintained by `rcarriga`. Not a fork. |
| Force-pushes | 13, all by `rcarriga` on `feat/*` branches, 2023-12 to 2024-02. None on `master`. |
| History signatures | No loader files, hidden whitespace code, `folderOpen` or `0x` strings in any commit |
| Files outside Lua | CI workflows, `.releaserc.json`, 3 bash dev scripts, test fixtures |
| Risky calls | 1 `vim.loop.spawn` in `nio.process.run`, a documented API |
| Downloads | None at runtime |

## Findings

No findings. These points were checked:

### Latest commit, from a first-time contributor

- [`edcc181`](https://github.com/nvim-neotest/nvim-nio/commit/edcc181a875301dd21840189aa2f2f9ad69fc172) is the squash of [PR #34](https://github.com/nvim-neotest/nvim-nio/pull/34) by Alexey Gavrilov, merged 2026-07-15.
- The diff changes 3 calls in [`lua/nio/lsp.lua`](https://github.com/nvim-neotest/nvim-nio/blob/edcc181a875301dd21840189aa2f2f9ad69fc172/lua/nio/lsp.lua) from `client.x(...)` to `client:x(...)`, plus matching mocks in `tests/lsp_spec.lua` (9+/9-). Fact (judge checked with `git show`).
- Author `+0200` and committer `GitHub +0100` share the same instant (09:12:20 UTC).
    - All 5 PR squash merges ([#10](https://github.com/nvim-neotest/nvim-nio/commit/ed70af8ad9d4dafdb55539ed2b4454aac2a2a0c3), [#13](https://github.com/nvim-neotest/nvim-nio/commit/7054695117581bdb0183b8d27d8d82b4a2ac8958), [#18](https://github.com/nvim-neotest/nvim-nio/commit/def97d9351bf423f4302b9b76fd4e9729e85086c), [#21](https://github.com/nvim-neotest/nvim-nio/commit/a428f309119086dc78dd4b19306d2d67be884eee), [#34](https://github.com/nvim-neotest/nvim-nio/commit/edcc181a875301dd21840189aa2f2f9ad69fc172)) show the same zone pattern.
    - **Inference** (high): this is GitHub's normal web-merge pattern, not a rewrite.

### Force-pushes to feature branches

- The [force-push activity page](https://github.com/nvim-neotest/nvim-nio/activity?activity_type=force_push) has no next page and lists 13 force-pushes: 6 to `feat/inital-plugin`, 6 to `feat/file-module`, 1 to `feat/process` (judge recounted from w3's saved copy).
- w2 and w3 fetched the rewritten SHAs. Every one only touched Lua, docs, tests, `LICENCE.md` and CI.
- w2: the last `feat/file-module` tip [`a5818ac`](https://github.com/nvim-neotest/nvim-nio/commit/a5818ac31c0ec1b3f8ab87c9d00d7d6d35eba106) has the same tree as the squash [`5a3a06e`](https://github.com/nvim-neotest/nvim-nio/commit/5a3a06e5df34f1b4fc1500622b10620c49c60da6) on `master`.
- **Inference** (high): this is the maintainer amending short-lived feature branches.

### Late committer date on `2f6137d`

- [`2f6137d`](https://github.com/nvim-neotest/nvim-nio/commit/2f6137d516b1aee97c1a8bb01181edff012d65cc) was authored 2024-08-21 and committed 2025-01-20, by the same identity.
- It changes 3 doc comments only.
- **Inference** (high): a local commit rebased before the push of [`21f5324`](https://github.com/nvim-neotest/nvim-nio/commit/21f5324bfac14e22ba26553caf69ec76ae8a7662) (`v1.10.1`).

### Code at the tip

- There is no `plugin/`, `ftdetect/` or `after/` directory, so no code runs until `require("nio")`.
- The judge's grep of `lua/` (excluding `lsp-types.lua`) for `os.execute`, `io.popen`, `vim.fn.system`, `jobstart`, `vim.system`, `termopen`, `load`, `loadstring`, `dofile` and URLs found only `vim.loop.spawn` in [`lua/nio/process.lua:94`](https://github.com/nvim-neotest/nvim-nio/blob/edcc181a875301dd21840189aa2f2f9ad69fc172/lua/nio/process.lua#L94).
- [`lua/nio/curl.lua`](https://github.com/nvim-neotest/nvim-nio/blob/edcc181a875301dd21840189aa2f2f9ad69fc172/lua/nio/curl.lua) is an empty stub, `function nio.curl.request(opts) end`, and no other file requires it.
- There is no `package.json`. `.releaserc.json` is used only by `npx semantic-release` in CI.

## Not Checked

- GPG signatures: `gpg` isn't installed. The 5 PR merges carry a `gpgsig` header.
- Push events and PR metadata: the judge didn't use the GitHub API. The investigators' API claims (PR #34 merged by `rcarriga`, empty user events) weren't rechecked.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Commit count | Not given | 57 | 42 (`--all`) | 41 on `master`, 42 in `--all`. w2 probably counted fetched force-push objects. |
| `nio.curl` | "documented stub" | Undocumented, unused | Stub, not required by `init.lua` | Empty stub, required by no file. Harmless. |

## Sources

- Repo: https://github.com/nvim-neotest/nvim-nio
- Force-pushes: https://github.com/nvim-neotest/nvim-nio/activity?activity_type=force_push
- Tip: https://github.com/nvim-neotest/nvim-nio/commit/edcc181a875301dd21840189aa2f2f9ad69fc172
- PR: https://github.com/nvim-neotest/nvim-nio/pull/34
- Release: https://github.com/nvim-neotest/nvim-nio/releases/tag/v1.10.1
