# nvim-neotest/neotest

Reviewed 2026-12-13 at [`27bf921`](https://github.com/nvim-neotest/neotest/commit/27bf921498043f7ecd821d6db68d05de244bbd02) on `master`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash, Kimi K3.1 Pro, Claude Opus 5.5.

## Verdict

**Clean**: no loader files, hidden code or downloads, `master` was never force-pushed, and every process launch serves the documented test-runner feature.

| Check | Result |
| --- | --- |
| Owner and repo | `nvim-neotest` org repo since 2022, not a fork, not archived |
| Force-pushes | 30 in the full log, all on 5 feature branches by `rcarriga`, none on `master` |
| History signatures | No loader files, `folderOpen`, `_0x` names, Ethereum addresses or long-whitespace code in any commit |
| Files outside Lua | CI yaml, `scripts/{docgen,style,test}`, `tests/init.vim`, `.releaserc.json`, one ftplugin `.vim` |
| Risky calls | `jobstart` for test commands, `vim.loop.spawn` for adapters, a localhost child nvim, 3 `loadstring` |
| Downloads | None from plugin code |

## Findings

No red flags. Notes:

### Feature branches were force-pushed

- The [force-push log](https://github.com/nvim-neotest/neotest/activity?activity_type=force_push) lists 30 entries (`hasNextPage: false`), all by `rcarriga`.
- Branches: `ci/fix-test-stage` (10, 2026-03), `feat/use-external-nio` (8), `feat/watch-consumer` (7), `feat/nio-async-library` (3), `fix/subprocess/load-adapters` (2).
- w2 fetched all 60 before/after commits and found only CI and test changes, with no red-flag patterns.
- **Inference**, high confidence: routine branch iteration, not the loader-swapping pattern.

### Child Neovim over a localhost RPC socket

- [`lua/neotest/lib/subprocess.lua:36`](https://github.com/nvim-neotest/neotest/blob/27bf921498043f7ecd821d6db68d05de244bbd02/lua/neotest/lib/subprocess.lua#L36) calls `serverstart("localhost:0")`.
- [Line 44](https://github.com/nvim-neotest/neotest/blob/27bf921498043f7ecd821d6db68d05de244bbd02/lua/neotest/lib/subprocess.lua#L44) starts a headless child nvim, which connects back with `sockconnect("tcp", ...)` at [line 185](https://github.com/nvim-neotest/neotest/blob/27bf921498043f7ecd821d6db68d05de244bbd02/lua/neotest/lib/subprocess.lua#L185).
- Fact: no remote host is involved. It is used for treesitter parsing off the main thread.
- **Inference**, medium confidence: any local process can reach the listener during the session. This is a design trade-off, not malice.

### `loadstring` on user and adapter strings

- [`plugin/neotest.lua:136`](https://github.com/nvim-neotest/neotest/blob/27bf921498043f7ecd821d6db68d05de244bbd02/plugin/neotest.lua#L136) evaluates `:Neotest` command arguments typed by the user.
- [`lua/neotest/lib/treesitter/init.lua:146,153`](https://github.com/nvim-neotest/neotest/blob/27bf921498043f7ecd821d6db68d05de244bbd02/lua/neotest/lib/treesitter/init.lua#L146) loads adapter-supplied `build_position`/`position_id` strings.
- Fact: inputs come from the user or installed adapters, not the network.

### Old Dockerfile in history

- A `Dockerfile` existed from [`2a19a5d`](https://github.com/nvim-neotest/neotest/commit/2a19a5d) (2022-02) until [`48e4c17`](https://github.com/nvim-neotest/neotest/commit/48e4c17) (2022-08).
- It downloaded Neovim nightly and cloned plenary and tree-sitter-lua from GitHub for tests. It is not in the tree at HEAD.
- Fact. Dev tooling only, never loaded by Neovim.

## Not Checked

- Repo, org and `rcarriga` events APIs: rate-limited (403). The activity pages and org repo page were used instead.
- `rcarriga`'s pushes to repos outside the org.
- Commit signatures were not verified cryptographically. w3 only confirmed that `gpgsig` headers are present.
- CI workflows (`npx semantic-release`, luarocks upload) run on GitHub only and weren't audited.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Commit count | Not stated | 541 | 468 | Judge counts 465 on `master` and 468 across clone refs. w2's 541 includes the fetched force-push commits. |
| Localhost RPC socket | Not raised | Mentioned as child nvim | Raised as a note | Confirmed by `git grep`. A note, not a red flag. |

## Sources

- [Repository](https://github.com/nvim-neotest/neotest)
- [Tip commit](https://github.com/nvim-neotest/neotest/commit/27bf921498043f7ecd821d6db68d05de244bbd02)
- [Force-push activity](https://github.com/nvim-neotest/neotest/activity?activity_type=force_push)
- [Master activity](https://github.com/nvim-neotest/neotest/activity?ref=master)
- [Org repositories](https://github.com/orgs/nvim-neotest/repositories)
- [Integrated strategy `jobstart`](https://github.com/nvim-neotest/neotest/blob/27bf921498043f7ecd821d6db68d05de244bbd02/lua/neotest/client/strategies/integrated/init.lua#L44)
- [Process `vim.loop.spawn`](https://github.com/nvim-neotest/neotest/blob/27bf921498043f7ecd821d6db68d05de244bbd02/lua/neotest/lib/process/init.lua#L34)
