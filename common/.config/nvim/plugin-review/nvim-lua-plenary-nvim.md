# nvim-lua/plenary.nvim

Reviewed 2026-12-13 at [`74b06c6`](https://github.com/nvim-lua/plenary.nvim/commit/74b06c6c75e4eeb3108ec01852001636d85a932b) on `master`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash, Kimi K3.1 Pro, Claude Opus 5.5.

## Verdict

**Clean**: none of the red flags turned up in the history, files or code. The only notable point is that upstream has announced the end of maintenance.

| Check | Result |
| --- | --- |
| Owner and repo | Org-owned `nvim-lua`, not a fork, not archived yet, no redirect |
| Force-pushes | 5, all on side branches `fix/ci` and `fix/cithings`, none on `master` |
| History signatures | No loader files, hidden whitespace code, `folderOpen` or Ethereum addresses in 416 commits |
| Files outside Lua | Only [`scripts/update_vararg.py`](https://github.com/nvim-lua/plenary.nvim/blob/74b06c6c75e4eeb3108ec01852001636d85a932b/scripts/update_vararg.py), a dev code generator from 2021 |
| Risky calls | `plenary.curl`, `Job` (`uv.spawn`), `termopen`, test-harness `loadstring`: all documented library features |
| Downloads | None at runtime or install. No `build` hook |

## Findings

### Upstream announced end of maintenance

- [`74b06c6`](https://github.com/nvim-lua/plenary.nvim/commit/74b06c6c75e4eeb3108ec01852001636d85a932b) ([PR #677](https://github.com/nvim-lua/plenary.nvim/pull/677), 2026-04-10, Simon Hauser) changes only `README.md`.
- README line 7: "This repository is no longer actively maintained and will be officially archived soon."
- README line 9: critical bugs may still be addressed until 2026-06-30.
- It names no new owner or repo, so it is not a handover.
- Why it matters: no more security fixes are expected, and a later ownership change would be less likely to be noticed.
- Fact. Not a red flag.

### Force-pushes on side branches only

- The [force-push page](https://github.com/nvim-lua/plenary.nvim/activity?activity_type=force_push) has 5 entries and `"hasNextPage":false`.
- `fix/ci`, 2025-02-11: `9e708e2` to [`d45b16d`](https://github.com/nvim-lua/plenary.nvim/commit/d45b16d337fc51731dc71be92d0708c8ec03ec2c). One-line CI change: `nvim-linux64.tar.gz` to `nvim-linux-x86_64.tar.gz`.
- `fix/cithings`, 4 pushes on 2023-05-24 by Conni2461. The net diff touches only `.gitignore`, `README.md`, `doc/plenary-test.txt` and `lua/plenary/test_harness.lua`. The branch no longer exists.
- **Inference, high confidence:** ordinary CI iteration by a maintainer, not the loader-swapping pattern.

### Risky calls match documented features

- [`lua/plenary/curl.lua`](https://github.com/nvim-lua/plenary.nvim/blob/74b06c6c75e4eeb3108ec01852001636d85a932b/lua/plenary/curl.lua) runs `curl` (or `g:plenary_curl_bin_path`) with URLs the caller gives. No hardcoded hosts.
- [`lua/plenary/job.lua:403`](https://github.com/nvim-lua/plenary.nvim/blob/74b06c6c75e4eeb3108ec01852001636d85a932b/lua/plenary/job.lua#L403): `uv.spawn` for the `Job` API.
- [`lua/plenary/run.lua:8`](https://github.com/nvim-lua/plenary.nvim/blob/74b06c6c75e4eeb3108ec01852001636d85a932b/lua/plenary/run.lua#L8): `termopen` with a command the caller gives.
- [`lua/plenary/test_harness.lua:38`](https://github.com/nvim-lua/plenary.nvim/blob/74b06c6c75e4eeb3108ec01852001636d85a932b/lua/plenary/test_harness.lua#L38): `loadstring` parses the options of `:PlenaryBustedDirectory`.
- [`scripts/update_filetypes_from_github.lua`](https://github.com/nvim-lua/plenary.nvim/blob/74b06c6c75e4eeb3108ec01852001636d85a932b/scripts/update_filetypes_from_github.lua) fetches GitHub linguist's `languages.yml`. It is a dev script and the plugin never loads it.
- Fact, from all 3 investigators.

## Not Checked

- Commit signatures were matched by key ID only (w3), not cryptographically verified, because `gpg` isn't installed.
- Normal pushes before 2024-04-22 (activity page 1 only). The force-push filter covers all time.
- Vendored `lua/luassert/` was only grepped, not read line by line.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-push count | 1 (`fix/ci`) | 5 | 5 | 5: the saved force-push page lists 1 `fix/ci` and 4 `fix/cithings` refs. w1 missed the 2023 entries |
| Archive date | "Q2 2026" | "Archive planned" | Bugs fixed until 2026-06-30 | All consistent with the README text |

## Sources

- Repo: https://github.com/nvim-lua/plenary.nvim
- Activity: https://github.com/nvim-lua/plenary.nvim/activity
- Force-pushes: https://github.com/nvim-lua/plenary.nvim/activity?activity_type=force_push
- Org repos: https://github.com/orgs/nvim-lua/repositories?type=all&sort=updated
- Tip commit: https://github.com/nvim-lua/plenary.nvim/commit/74b06c6c75e4eeb3108ec01852001636d85a932b
- `fix/ci` tip: https://github.com/nvim-lua/plenary.nvim/commit/d45b16d337fc51731dc71be92d0708c8ec03ec2c
- Keys: https://github.com/web-flow.gpg, https://github.com/Conni2461.gpg
