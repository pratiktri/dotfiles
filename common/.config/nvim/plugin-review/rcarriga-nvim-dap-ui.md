# rcarriga/nvim-dap-ui

Reviewed 2026-12-13 at [`cc9dd33`](https://github.com/rcarriga/nvim-dap-ui/commit/cc9dd33aade7f20bae414d0cba163bc60d4d4b43) on `master`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), Kimi K3.1 Pro (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: the same owner since 2021, no rewrites of `master`, no loader files or hidden code in history, and no shell or network calls in the plugin Lua.

| Check | Result |
| --- | --- |
| Owner and repo | `rcarriga` since the first commit (2021-03-18). Not a fork, no redirect |
| Force-pushes | 5, all on PR branch `feat/use-external-nio`, none on `master` |
| History signatures | No loader files, whitespace-hidden code or `folderOpen` in any commit |
| Files outside Lua | Dev scripts, CI, docs `Dockerfile`. No `package.json` or `.vscode/` |
| Risky calls | None in `lua/` |
| Downloads | None from plugin code. Only the manual dev script `scripts/generate_types` |

## Findings

No red flags. The notes below were checked because they look like red-flag patterns.

### Force-pushes on a PR branch only

- The [force-push activity page](https://github.com/rcarriga/nvim-dap-ui/activity?activity_type=force_push) lists 5 pushes by `rcarriga` to `feat/use-external-nio`, 2023-12-22 to 2024-03-18 (w2, w3).
- The chain is `c0365b0` -> `404a80f` -> `101372e` -> `c7a10a1` -> `862b4e3` -> [`fc475d1`](https://github.com/rcarriga/nvim-dap-ui/commit/fc475d1423df23441472f0a1b751a68fe8a1df59).
- The diffs between versions touch only Lua, tests, docs and README (w1, w2, w3).
- Judge check: `git diff --quiet fc475d1 f7d75cc` returned 0. The final version is the same tree that landed on `master` as [`f7d75cc`](https://github.com/rcarriga/nvim-dap-ui/commit/f7d75cc) (PR [#311](https://github.com/rcarriga/nvim-dap-ui/pull/311)).
- **Inference** (high confidence): a normal rebase of a PR branch, not the worm pattern.

### Author name changed to `rcarriga`

- The 3 most recent owner commits ([`1a66cab`](https://github.com/rcarriga/nvim-dap-ui/commit/1a66cabaa4a4da0be107d5eda6d57242f0fe7e49), [`e50fb7a`](https://github.com/rcarriga/nvim-dap-ui/commit/e50fb7a1dc10e8ae6060bbed1a1274883cd5c095), [`cc9dd33`](https://github.com/rcarriga/nvim-dap-ui/commit/cc9dd33aade7f20bae414d0cba163bc60d4d4b43)) use `rcarriga <rcarriga@tcd.ie>` instead of `Rónán Carrigan <rcarriga@tcd.ie>`.
- The email and `+0100` zone are unchanged (judge check: `git log -4 master`).
- [rcarriga/nvim-notify](https://github.com/rcarriga/nvim-notify) uses the same name since 2024-12-28 (w3).
- The 3 commits are a doc fix, a prompt fix and a stylua reformat (w3).
- **Inference** (high confidence): a git config change by the same owner, not a takeover.

### Dev script downloads the DAP schema

- [`scripts/generate_types`](https://github.com/rcarriga/nvim-dap-ui/blob/cc9dd33aade7f20bae414d0cba163bc60d4d4b43/scripts/generate_types) is a Python dev script that fetches the unpinned [DAP protocol JSON](https://github.com/microsoft/debug-adapter-protocol) from `raw.githubusercontent.com`.
- It generates Lua type stubs. Neovim, lazy.nvim and CI never run it.
- [CI](https://github.com/rcarriga/nvim-dap-ui/blob/cc9dd33aade7f20bae414d0cba163bc60d4d4b43/.github/workflows/workflow.yaml) downloads and runs a `norcalli/bot-ci` setup script, but only on GitHub Actions (w1).
- Fact: neither runs on the user's machine.

## Not Checked

- Commit signatures with `gpg`, which isn't installed. w3 read the raw `gpgsig` headers instead: the owner's direct commits are unsigned.
- The non-default branch `feat/new-api` (`443c3ce`) was covered only by the `--all` history searches.
- The full list of non-force pushes before mid-2024: the activity page didn't render it for w1. w3 traced every `master` push from 2024-07-13 to the tip.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Date of [`fe681d6`](https://github.com/rcarriga/nvim-dap-ui/commit/fe681d6) | Early 2024, part of the rebase | Not raised | Not raised | Wrong. Authored 2022-11-19 and committed 2023-01-26. An ordinary older commit, not part of the force-pushes |
| Author name change | Not raised | Not raised | Same owner | Same owner: the email and zone are unchanged |

## Sources

- Repo: https://github.com/rcarriga/nvim-dap-ui
- Activity: https://github.com/rcarriga/nvim-dap-ui/activity
- Force-pushes: https://github.com/rcarriga/nvim-dap-ui/activity?activity_type=force_push
- Owner repos: https://github.com/rcarriga?tab=repositories
- Tip: https://github.com/rcarriga/nvim-dap-ui/commit/cc9dd33aade7f20bae414d0cba163bc60d4d4b43
- PR #311: https://github.com/rcarriga/nvim-dap-ui/pull/311
- nvim-notify: https://github.com/rcarriga/nvim-notify
