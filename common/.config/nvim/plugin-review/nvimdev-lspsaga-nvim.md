# nvimdev/lspsaga.nvim

Reviewed 2026-12-13 at [`509a0f9`](https://github.com/nvimdev/lspsaga.nvim/commit/509a0f9ff1f9f976cdab2744393af4a265dca7d5) on `main`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), Kimi K3.1 Pro (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: no loader files, hidden code, downloads or signs of a hostile takeover in any of the 1748 commits; one latent shell-escaping bug in hover link opening, not malice.

| Check | Result |
| --- | --- |
| Owner and repo | Not a fork, moved from `glepnir` to the `nvimdev` org, `glepnir` still maintains it |
| Force-pushes | 44, all by `glepnir`, 2023-03-26 to 2024-08-16, small Lua/doc diffs |
| History signatures | No loader files, hidden whitespace code or Ethereum addresses in any commit |
| Files outside Lua | Only `.github/` (CI, templates, funding), `.stylua.toml`, `README.md`, `LICENSE`, docs |
| Risky calls | `termopen` (float terminal), `uv.spawn('rg')` (project rename), `:!xdg-open` (hover links) |
| Downloads | None from plugin code. 2 test-only `git clone` calls |

## Findings

### Hover links are passed to the shell with weak escaping

- [`lua/lspsaga/hover.lua:52`](https://github.com/nvimdev/lspsaga.nvim/blob/509a0f9ff1f9f976cdab2744393af4a265dca7d5/lua/lspsaga/hover.lua#L52) runs `fn.execute('!xdg-open ' .. fn.escape(link, '#'))` (or `!open`, `!explorer`, `!wslview`).
- `link` is the target of a markdown link in the LSP hover text, matched with `%]%((.-)%)`.
- Only `#` is escaped, so `;`, `|`, backticks, `%` or `!` in the link reach `:!` and the shell.
- It runs only when the user presses `gx` (default `open_link`) on a link inside the hover window.
- Present since [`3e9f186`](https://github.com/nvimdev/lspsaga.nvim/commit/3e9f1860ed6b86dd3544d9c365c7aeed3d4ea380) (2023-03-26), a feature refactor, not a recent change.
- Why it matters: hover text can come from third-party package docs, so a crafted link could run a command on `gx`.
- **Inference** (high confidence): a bug, not malicious code. Found by the judge. No investigator reported it.

### Committer zone `-0500` on the Dec 2026 merges

- The 6 newest PR merges, e.g. [`509a0f9`](https://github.com/nvimdev/lspsaga.nvim/commit/509a0f9ff1f9f976cdab2744393af4a265dca7d5) and [`b14b0d3`](https://github.com/nvimdev/lspsaga.nvim/commit/b14b0d3), have committer `GitHub` with zone `-0500`. Earlier merges use `+0800`.
- `git log --format='%ci' main`: 1443 `+0800`, 295 `+0000` (docs bot), 6 `-0500`, 1 `+0100`, 1 `+0200`.
- The diff `cf6fc94..509a0f9` holds only `lua/` fixes, `test/*_spec.lua` and one doc line (w3).
- **Inference** (medium confidence): GitHub web merges by contributors in a US zone, e.g. [`4ebacf8`](https://github.com/nvimdev/lspsaga.nvim/commit/4ebacf8) has author and committer both at `-0500`. Not the worm pattern.

### Force-pushes

- The force-push activity lists 44 events: 41 on `main`, 2 on `ref`, 1 on `version_3`, all by `glepnir`.
- Latest on `main`: [`3f94cd9`](https://github.com/nvimdev/lspsaga.nvim/commit/3f94cd9e1ebe2ceaa1ceb8ec72e38a14a1754493) to [`410f30c`](https://github.com/nvimdev/lspsaga.nvim/commit/410f30c30c65ac39ff0c2a3b481975e9657a4487), 2024-06-09.
- w2 read all 44 before/after diffs. w3 checked their paths and sizes. Neither found non-Lua/doc paths or loader content.

### Other runtime calls

- [`floaterm.lua:73`](https://github.com/nvimdev/lspsaga.nvim/blob/509a0f9ff1f9f976cdab2744393af4a265dca7d5/lua/lspsaga/floaterm.lua#L73): `termopen` of `$SHELL` or the `:Lspsaga term_toggle` argument.
- [`rename/project.lua:172`](https://github.com/nvimdev/lspsaga.nvim/blob/509a0f9ff1f9f976cdab2744393af4a265dca7d5/lua/lspsaga/rename/project.lua#L172): `uv.spawn('rg', ...)` with an argument list, no shell.
- [`test/helper.lua:25`](https://github.com/nvimdev/lspsaga.nvim/blob/509a0f9ff1f9f976cdab2744393af4a265dca7d5/test/helper.lua#L25) and [`:49`](https://github.com/nvimdev/lspsaga.nvim/blob/509a0f9ff1f9f976cdab2744393af4a265dca7d5/test/helper.lua#L49): clone nvim-treesitter and nvim-lspconfig for CI. [`test/fake_lsp.lua:47`](https://github.com/nvimdev/lspsaga.nvim/blob/509a0f9ff1f9f976cdab2744393af4a265dca7d5/test/fake_lsp.lua#L47) spawns `lua`. Test-only.
- The only URL in plugin code is a TODO comment in [`codeaction/init.lua:128`](https://github.com/nvimdev/lspsaga.nvim/blob/509a0f9ff1f9f976cdab2744393af4a265dca7d5/lua/lspsaga/codeaction/init.lua#L128).

## Not Checked

- Commit signatures: `gpg` isn't installed. Only `gpgsig` header presence was seen.
- Pre-rewrite objects not in the fetched history beyond the 44 listed force-push endpoints.
- The hover escaping bug wasn't tested: running plugin code is forbidden.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-pushes | Activity page login-walled | 44, benign | 44, all `glepnir`, benign | 44, all `glepnir` (w3 `fp_all.tsv`) |
| Process calls | "No `vim.system`, `jobstart`" | Lists `rg` spawn | `termopen` and test clones only | `uv.spawn('rg')` and `:!xdg-open` also exist |
| Redirect | `glepnir/lspsaga.nvim` 301 to `nvimdev` | Same | "No redirect" (canonical URL) | Both true: canonical URL is direct, old URL redirects |
| `-0500` merges | Not mentioned | Not mentioned | Benign, medium confidence | Benign, contributor-zone web merges |

## Sources

- Repo: https://github.com/nvimdev/lspsaga.nvim
- Old owner URL: https://github.com/glepnir/lspsaga.nvim
- Force-pushes: https://github.com/nvimdev/lspsaga.nvim/activity?activity_type=force_push
- Activity: https://github.com/nvimdev/lspsaga.nvim/activity
- Org repos: https://github.com/orgs/nvimdev/repositories?type=all&sort=updated
- Maintainer: https://github.com/glepnir
- Hover link code: [`hover.lua`](https://github.com/nvimdev/lspsaga.nvim/blob/509a0f9ff1f9f976cdab2744393af4a265dca7d5/lua/lspsaga/hover.lua#L19-L54)
- CI: [`.github/workflows/ci.yml`](https://github.com/nvimdev/lspsaga.nvim/blob/509a0f9ff1f9f976cdab2744393af4a265dca7d5/.github/workflows/ci.yml)
