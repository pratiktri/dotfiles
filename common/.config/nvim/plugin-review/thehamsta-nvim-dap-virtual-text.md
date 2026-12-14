# theHamsta/nvim-dap-virtual-text

Reviewed 2026-12-14 at [`fbdb48c`](https://github.com/theHamsta/nvim-dap-virtual-text/commit/fbdb48c2ed45f4a8293d0d483f7730d24467ccb6) on `master`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), DeepSeek V4.1 Flash (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: a small Lua plugin with no process, network or dynamic-code calls. No commit adds a loader file, and `master` has never been force-pushed.

| Check | Result |
| --- | --- |
| Owner and repo | Same owner since 2020-08-24, not a fork |
| Force-pushes | 20 on record, all to feature branches, none to `master` |
| History signatures | No loader files, hidden-whitespace code or Ethereum addresses in any commit |
| Files outside Lua | CI workflow, `scripts/style-check.sh` (luacheck), one Python test case, lint configs |
| Risky calls | None. Only `require` of `dap` and `nvim-treesitter` (via `pcall`) |
| Downloads | None, no build hook |

## Findings

### Pacific-zone committer dates on the owner's rebases

- 13 commits have a committer zone of `-0800` (9) or `-0700` (4). Source: `git log --all --format=%ci`.
- The pair [`27e93ba`](https://github.com/theHamsta/nvim-dap-virtual-text/commit/27e93ba0c5e33f76ee3ca88df30a101116d84c60) and [`6d3da4b`](https://github.com/theHamsta/nvim-dap-virtual-text/commit/6d3da4b786d33e35526e089d85b238c08ce78def) matches the worm's metadata pattern.
    - Authored 15:18 and 15:22 `+0100`.
    - Both committed 06:29 `-0800` the same day.
- Fact: their content is benign.
    - `27e93ba` edits 3 lines in `lua/nvim-dap-virtual-text/virtual_text.lua`.
    - `6d3da4b` bumps action versions in [`.github/workflows/style-check.yml`](https://github.com/theHamsta/nvim-dap-virtual-text/blob/master/.github/workflows/style-check.yml).
- Fact: [`8db23ea`](https://github.com/theHamsta/nvim-dap-virtual-text/commit/8db23ea51203b5f00ad107a0cef7e0b2d7a0476c) and [`43fbc42`](https://github.com/theHamsta/nvim-dap-virtual-text/commit/43fbc42c294b08fa115fa62de640fb6542acde1a) touch only `virtual_text.lua`.
- Fact: 12 of the 13 are committed by `Stephan Seitz <stephan.seitz@fau.de>`, the owner's usual address. The 13th is a GitHub web merge (`noreply@github.com`, 2022-08-05).
- Fact (w2, w3): each rebased commit has an earlier copy on a feature branch with the same tree or patch-id, e.g. `8db23ea` = `6356ffd`.
- **Inference** (high confidence): these are the owner's own rebases from a US Pacific machine, not tampering. No rewrite added a file.

### `.luacheckcache` in old history

- Added in 2021 and [removed on 2023-01-28](https://github.com/theHamsta/nvim-dap-virtual-text/commit/7f7f2af549e72a0b7bddc3b4f827beb027ea8ce3).
- Its `local A,B,C,...="113","pcall","require",...` header looks obfuscated.
- Fact: the file is a serialised luacheck cache with `/home/stephan/.local/share/nvim/...` paths. Nothing loads it.

## Not Checked

- Push events for `master`: the last push (2025-05-25) is older than GitHub's events window. The force-push activity page (`hasNextPage: false`) was used instead.
- Commit signatures: the owner's commits are unsigned (`%G?` = `N`, per w3).
- Objects dropped by force-pushes: only SHAs named on the activity page could be fetched (w2).

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Pacific-zone commits | Not mentioned | 9 `-0800`, 3 `-0700` | 9 `-0800`, 4 `-0700` | Both correct: w2 counted only the owner's address and left out the GitHub web merge |
| Commit count | 164 | - | - | 164 on all refs, 145 on `master` |

## Sources

- [Repository](https://github.com/theHamsta/nvim-dap-virtual-text)
- [Tip commit `fbdb48c`](https://github.com/theHamsta/nvim-dap-virtual-text/commit/fbdb48c2ed45f4a8293d0d483f7730d24467ccb6)
- [Force-push activity](https://github.com/theHamsta/nvim-dap-virtual-text/activity?activity_type=force_push): 20 entries on `inline-text` (9), `prepare-for-nvimtreesitter-refactor` (4), `really-remove-nvim-treesitter-dependency` (3), `pcall-reqeust-scopes` (2), `pcall-getparser` (1) and `nvim-treesitter-needed-for-locals` (1)
- [`scripts/style-check.sh`](https://github.com/theHamsta/nvim-dap-virtual-text/blob/master/scripts/style-check.sh): runs `luacheck` only
- [`test_cases/issue_36_value_not_updated.py`](https://github.com/theHamsta/nvim-dap-virtual-text/blob/master/test_cases/issue_36_value_not_updated.py): imports only `operator`
- Files ever added (`git log --all --diff-filter=A`): the files above plus `.gitignore`, `.luacheckcache`, `.luacheckrc`, `.stylua.toml`, `LICENSE.txt`, `README.md`, two Lua modules, and `plugin/nvim-dap-virtual-text.vim` (removed in [`ccfbf7b`](https://github.com/theHamsta/nvim-dap-virtual-text/commit/ccfbf7bd8cb9983b1804f3ca9fab3ee5fd7462ec))
