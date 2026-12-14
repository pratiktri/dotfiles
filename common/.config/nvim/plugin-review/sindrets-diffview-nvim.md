# sindrets/diffview.nvim

Reviewed 2026-12-13 at [`4516612`](https://github.com/sindrets/diffview.nvim/commit/4516612fe98ff56ae0415a259ff6361a89419b0a) on `main`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), Kimi K3.1 Pro (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: pure Lua diff viewer that only spawns the configured `git`/`hg`, and both force-pushes to `main` are one-line owner amends.

| Check | Result |
| --- | --- |
| Owner and repo | Same owner `sindrets` since 2021-05-01, not a fork, no redirect |
| Force-pushes | 25, all by `sindrets`, 2 on `main`, both one-line amends |
| History signatures | No loader files, hidden whitespace code, obfuscation or Ethereum addresses in any of 317 commits |
| Files outside Lua | Docs, `Makefile`, `.github/` templates, linter configs. No JS, Python, Gradle or `.vscode/` |
| Risky calls | One `uv.spawn` in `job.lua`, fed by `git_cmd`/`hg_cmd` |
| Downloads | None at runtime. Dev/test-only `git clone` in `Makefile` and `scripts/test_init.lua` |

## Findings

No red flags. Notes:

### Force-pushes to `main`

- 2024-05-18: [`b6594d4`](https://github.com/sindrets/diffview.nvim/commit/b6594d40702344e35ed7badb6b49fd65a9fc6b13) -> [`9bdd553`](https://github.com/sindrets/diffview.nvim/commit/9bdd5537575c2ea7925b71ae06585b934beea13d).
    - Judge check: `git diff --stat` gives `Makefile | 2 +-`. The `clean` target also removes `.dev`.
- 2023-05-25: [`f02f89c`](https://github.com/sindrets/diffview.nvim/commit/f02f89c21d450d3193adb0fbbc8fd29bbb43f1b3) -> [`9d3c633`](https://github.com/sindrets/diffview.nvim/commit/9d3c633efff67f276b1af0ef3ab15fd0bed866ca).
    - Judge check: `git diff --stat` gives `.github/ISSUE_TEMPLATE/bug_report.yml | 2 +-`, a `discription` -> `description` typo fix.
- The other 23 are on feature branches such as `refactor/streams` and `feat/reflog-improvements`.
    - **Inference** (high confidence): ordinary rebase work, not the worm's loader-file swaps.

### Process and network code

- [`lua/diffview/job.lua#L301`](https://github.com/sindrets/diffview.nvim/blob/4516612fe98ff56ae0415a259ff6361a89419b0a/lua/diffview/job.lua#L301) is the only `uv.spawn`.
- Commands come from `git_cmd`/`hg_cmd`, defaults `{ "git" }`/`{ "hg" }` in [`config.lua#L42`](https://github.com/sindrets/diffview.nvim/blob/4516612fe98ff56ae0415a259ff6361a89419b0a/lua/diffview/config.lua#L42).
- `io.popen` was only in 2021 git helpers ([`2d77581`](https://github.com/sindrets/diffview.nvim/commit/2d77581)), and [`36e7c56`](https://github.com/sindrets/diffview.nvim/commit/36e7c56) removed it.
- [`scripts/test_init.lua`](https://github.com/sindrets/diffview.nvim/blob/4516612fe98ff56ae0415a259ff6361a89419b0a/scripts/test_init.lua) clones `nvim-lua/plenary.nvim` for `make test` only.
- [`Makefile`](https://github.com/sindrets/diffview.nvim/blob/4516612fe98ff56ae0415a259ff6361a89419b0a/Makefile) `dev` target clones `folke/neodev.nvim` pinned to `ce9a2e8e`.
- Judge check: across all commits, a grep for `loadstring`, `os.execute`, `curl`, `wget`, `_0x` names and 40-hex addresses only hit `undercurl` and `rawget`.

## Not Checked

- Commit signatures: `gpg` is not available, and no handover was found that needs them.
- Push activity before 2023-03-08: the activity page doesn't go back that far. The full-history grep covers that period.
- The 2024-08-02 repo-list update date (later than the last push, 2024-06-13) was not tied to an event.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-push count | 2 on `main` + 20 on branches | 25 | 25 | 25: the force-push list w2 saved has 25 entries |

## Sources

- [Repository](https://github.com/sindrets/diffview.nvim)
- [Force-push activity](https://github.com/sindrets/diffview.nvim/activity?activity_type=force_push)
- [Activity page](https://github.com/sindrets/diffview.nvim/activity)
- [Owner repositories](https://github.com/sindrets?tab=repositories)
- Tip [`4516612`](https://github.com/sindrets/diffview.nvim/commit/4516612fe98ff56ae0415a259ff6361a89419b0a)
