# neovim/nvim-lspconfig

Reviewed 2026-12-14 at [`6b6f65de`](https://github.com/neovim/nvim-lspconfig/commit/6b6f65de414c5e5962ce4f68e2a73bb4affcf334) on `master`.
Judge: Claude Opus 5.5. Investigators: Claude Opus 5.5 (w1), GLM 5.3 Flash (w2), Qwen3.8 27B (w3).

## Verdict

**Clean**: official Neovim org repo, no red flag in history or at the tip, no force-push to `master`, and every process or network call is a documented server feature.

| Check | Result |
| --- | --- |
| Owner and repo | `neovim` org since 2019-11-13, not a fork, no redirect |
| Force-pushes | 82 on the activity page, all on side branches, none on `master` |
| History signatures | No loader files, hidden code, `folderOpen`, `_0x` names or Ethereum addresses in any commit |
| Files outside Lua | CI shell scripts, workflows, `Makefile`, `flake.nix`, rockspec |
| Risky calls | `vim.system`/`jobstart` probe server tools; 1 `curl` OAuth flow in `gitlab_duo` |
| Downloads | None at the tip; an `npx` fetch in `gitlab_duo` was removed in [`7b3496db`](https://github.com/neovim/nvim-lspconfig/commit/7b3496db906a8cb21283b85eab77b46cd52b3119) |

## Findings

### `gitlab_duo` used to download its server with `npx` (fixed)

- [`adbfc92d`](https://github.com/neovim/nvim-lspconfig/commit/adbfc92dca5be02fc9426f52afa2e1d520a4dc05) (2025-11-15, [#4157](https://github.com/neovim/nvim-lspconfig/pull/4157)) set `cmd` to `npx` with `--registry=https://gitlab.com/api/v4/packages/npm/` to fetch and run `@gitlab-org/gitlab-lsp`.
- [`04834420`](https://github.com/neovim/nvim-lspconfig/commit/04834420f97043ddd7d516dee514e6ea278294ae) (2026-06-08) changed the flag to `--@gitlab-org:registry=`.
- [`7b3496db`](https://github.com/neovim/nvim-lspconfig/commit/7b3496db906a8cb21283b85eab77b46cd52b3119) (2026-12-11, [#4601](https://github.com/neovim/nvim-lspconfig/pull/4601)) replaced it with `cmd = { 'gitlab-lsp', '--stdio' }` ([line 316](https://github.com/neovim/nvim-lspconfig/blob/6b6f65de414c5e5962ce4f68e2a73bb4affcf334/lsp/gitlab_duo.lua#L316)).
- Before the fix, calling `vim.lsp.enable()` with no arguments could download and run the package.
- This setup isn't affected: [core/lsp.lua](/dotfiles/common/.config/nvim/lua/core/lsp.lua) passes an explicit server list to `vim.lsp.enable`.
- Fact. This was a design risk in the past, not a sign of compromise.

### `gitlab_duo` runs `curl` for GitLab OAuth

- [lsp/gitlab_duo.lua](https://github.com/neovim/nvim-lspconfig/blob/6b6f65de414c5e5962ce4f68e2a73bb4affcf334/lsp/gitlab_duo.lua#L52) uses `vim.system` to run `curl` against `gitlab_url .. '/oauth/token'` and `'/oauth/authorize_device'`.
- `gitlab_url` is hardcoded to `https://gitlab.com` in a local `config` table at line 52.
- It runs on `:LspGitLabDuoSignIn` and when the token is refreshed, and it saves the token to `stdpath('data')/gitlab_duo_oauth.json`.
- Fact. This is the documented OAuth device flow.

## Details

- Other process calls only probe the server's own toolchain: `go env` (gopls), `rustc --print sysroot` and `cargo metadata` (rust_analyzer), `golangci-lint version`, `tsc --version`, `muon analyze root-for`, `odin root`, a `roslyn_ls` probe, the `powershell_es` module lookup, and `relay-compiler` (relay_lsp).
- [`plugin/lspconfig.lua`](https://github.com/neovim/nvim-lspconfig/blob/6b6f65de414c5e5962ce4f68e2a73bb4affcf334/plugin/lspconfig.lua) only defines the `:Lsp*` user commands.
- `scripts/` (docgen, schema generation) is for development only and Neovim never loads it.
- Commit date gaps come from GitHub squash merges and maintainer rebases of old PRs (w1, w2).
- Judge check: the bare clone has only `master`, and its tip is `6b6f65de`. Searching all added files for `.vscode/`, a root `init`, `android/service` or `.bat` finds nothing.

## Not Checked

- The 82 force-pushed side-branch SHAs weren't diffed, except one spot check by w2 ([`b705969b`](https://github.com/neovim/nvim-lspconfig/commit/b705969b4e44d9626e724cc6e3f78feafe6d62ed), whitespace only). Those branches never reached `master`.
- Commit signatures weren't verified cryptographically because `gpg` isn't installed.
- The activity page goes back only to 2024-09-29. Full git history scans cover the earlier commits.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-push count | 82 | 30 | 82 | 82: w3's saved JSON has 82 entries, none on `refs/heads/master`. w2 counted only page 1 (30 entries). |
| `gitlab_url` | Fixed `gitlab.com` | "User's configured host" | Hardcoded | Hardcoded at line 52 of a local table |
| Past `npx` download | Reported | Not mentioned | Fix PR linked only | Confirmed in the clone: `npx` at lines 321-322 of `adbfc92d`, removed in `7b3496db` |

## Sources

- Repo: https://github.com/neovim/nvim-lspconfig
- Tip: https://github.com/neovim/nvim-lspconfig/commit/6b6f65de414c5e5962ce4f68e2a73bb4affcf334
- Force-pushes: https://github.com/neovim/nvim-lspconfig/activity?activity_type=force_push
- Master force-pushes: https://github.com/neovim/nvim-lspconfig/activity?ref=master&activity_type=force_push
- Org repos: https://github.com/orgs/neovim/repositories?sort=updated
- gitlab_duo added: https://github.com/neovim/nvim-lspconfig/commit/adbfc92dca5be02fc9426f52afa2e1d520a4dc05
- gitlab_duo fix: https://github.com/neovim/nvim-lspconfig/commit/7b3496db906a8cb21283b85eab77b46cd52b3119
