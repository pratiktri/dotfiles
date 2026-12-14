# SmiteshP/nvim-navic

Reviewed 2026-12-14 at [`455808f`](https://github.com/SmiteshP/nvim-navic/commit/455808fd0fae06e6d70fadfd61432275db8f34ce) on `master`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), DeepSeek V4.1 Flash (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: three Lua files that only make LSP requests, with no red flags in any of the 204 commits or 71 PR refs.

| Check | Result |
| --- | --- |
| Owner and repo | Same owner since 2022-05-23, not a fork, not archived |
| Force-pushes | 1 ever, 2023, feature branch, benign WIP amend. None on `master` |
| History signatures | No loader files, hidden whitespace code, `_0x` names or Ethereum addresses in any commit |
| Files outside Lua | Only `README.md`, `doc/navic.txt`, `LICENSE.md`, `.gitignore`, `.github/FUNDING.yml` |
| Risky calls | None in any commit |
| Downloads | None |

## Findings

No red flags. Facts checked by the judge:

### One force-push, on a feature branch

- [Force-push activity page](https://github.com/SmiteshP/nvim-navic/activity?activity_type=force_push) (cached by w2, `hasNextPage: false`): one entry.
- `refs/heads/lualine_color_correction`, 2023-04-22, [`cc12562`](https://github.com/SmiteshP/nvim-navic/commit/cc125627a321c1b18b49b729dfae2e25da31dc46) -> [`bf58725`](https://github.com/SmiteshP/nvim-navic/commit/bf587250f8e399da75b4efe12261e18d8783ecef).
- `git diff --stat cc12562 bf58725`: only `README.md`, `doc/navic.txt`, `lua/lualine/components/navic.lua` (103+/21-).
- `git merge-base --is-ancestor bf58725 HEAD`: exit 0, so it was merged to `master`.
- Fact.

### History and metadata

- `git ls-remote`: `master` is still `455808f`, a web merge of [#173](https://github.com/SmiteshP/nvim-navic/pull/173) dated 2026-09-02.
- `git log --all`: no commit has a committer zone that differs from its author zone.
- Files ever added on any branch: `.github/FUNDING.yml`, `.gitignore`, `LICENCE.md`, `LICENSE.md`, `README.md`, `doc/navic.txt` and four Lua files.
- `.gitignore` holds only `doc/tags`.
- No file in any commit has a run of 150+ whitespace characters.
- Fact.

### Code

- `git grep` over every commit in `*.lua`/`*.vim` for `os.execute`, `io.popen`, `io.open`, `vim.fn.system`, `jobstart`, `vim.system`, `termopen`, `loadstring`, `load(`, `dofile`, `curl`, `wget`, URLs, `_0x` and 40-hex addresses: 0 hits.
- The only external interaction is the LSP `textDocument/documentSymbol` request in [`lib.lua`](https://github.com/SmiteshP/nvim-navic/blob/455808fd0fae06e6d70fadfd61432275db8f34ce/lua/nvim-navic/lib.lua).
- No `plugin/` directory, so nothing is sourced at startup.
- Fact.

## Not Checked

- Recent push events: the cached API data predates the no-API rule. The judge used the activity page and the clones instead.
- Commit signatures: none are signed, and `gpg` isn't installed.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Files outside Lua | Docs, LICENSE, FUNDING, `.gitignore` | Only `FUNDING.yml` | Docs, LICENSE, FUNDING, `.gitignore` | w1 and w3 are right. w2 left out the docs |
| `tests/request_symbol.lua` | Not mentioned | In open PR #175 only | Not listed | w2 is right: the file is only on `refs/pull/175` (commit `0a9926d`), not on `master`, and it has no risky calls |

## Sources

- Repo: https://github.com/SmiteshP/nvim-navic
- Tip: https://github.com/SmiteshP/nvim-navic/commit/455808fd0fae06e6d70fadfd61432275db8f34ce
- Force-push activity: https://github.com/SmiteshP/nvim-navic/activity?activity_type=force_push
- Force-pushed commits: https://github.com/SmiteshP/nvim-navic/commit/cc125627a321c1b18b49b729dfae2e25da31dc46, https://github.com/SmiteshP/nvim-navic/commit/bf587250f8e399da75b4efe12261e18d8783ecef
- Open PR with the test file: https://github.com/SmiteshP/nvim-navic/pull/175
