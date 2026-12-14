# nvim-treesitter/nvim-treesitter

Reviewed 2026-12-14 at [`194492a`](https://github.com/nvim-treesitter/nvim-treesitter/commit/194492ac65136f5ad94e1815624cc8c2c59851c1) on `main`.
Judge: Claude Opus 5.5. Investigators: w1 (Claude Opus 5.5), w2 (GLM 5.3 Flash), w3 (Qwen3.8 27B).

## Verdict

**Clean**: no loader files, hidden code or worm signatures in history. The only network and native-code path is the documented parser download and compile from GitHub.

| Check | Result |
| --- | --- |
| Owner and repo | `nvim-treesitter` org since 2020-04-18, not a fork, no redirect |
| Force-pushes | 332 on `main` 2024-08-02 to 2025-05-16, all by `clason`, benign rebases. None since. |
| History signatures | No loader files, `folderOpen`, whitespace-hidden code or `_0x` names |
| Files outside Lua | Test fixtures under `tests/`, plus CI-only scripts and `Makefile` |
| Risky calls | `vim.system` for `curl`, `tar`, `tree-sitter` in `install.lua`, all documented |
| Downloads | 319 grammar tarballs, all `https://github.com`. 305 pinned to SHAs, 14 to tags. No checksum. |

## Findings

### Force-pushes to `main` during the rewrite (benign)

- 332 force-push events on `refs/heads/main`, 2024-08-02 to 2025-05-16, all pushed by [clason](https://github.com/clason) (lead maintainer).
- This was the rewrite period, before `main` replaced `master` as the default branch.
- w3 checked each event with `git merge-base --is-ancestor`: all amend or rebase recent commits and keep the author.
    - Net diffs touch only project files (`parsers.lua`, queries, `install.lua`, docs, tests, CI).
- Judge spot-check of the last one, [`9a47703`..`a663e69`](https://github.com/nvim-treesitter/nvim-treesitter/compare/9a47703a494eb80dec66b7c1ac7fe5bd0882a082...a663e6944784ca39a285348c5b7e3ac8ba14822d): `lua/nvim-treesitter/async.lua | 13 +++++++---` only.
- Tip `194492a` is a `pr_merge` by `nvim-treesitter-bot[bot]` on 2026-12-12.
- Fact. Normal maintainer workflow, not the repeated loader-swapping pattern.

### Parser downloads are not checksummed, and 14 are pinned only to tags

- [`install.lua`](https://github.com/nvim-treesitter/nvim-treesitter/blob/194492ac65136f5ad94e1815624cc8c2c59851c1/lua/nvim-treesitter/install.lua#L225) runs `curl -L <url>/archive/<revision>.tar.gz`, `tar -xzf`, then `tree-sitter build`.
    - The resulting `parser.so` is loaded into Neovim.
- No checksum or signature check. Integrity rests on HTTPS to GitHub and the pinned revision.
- [`parsers.lua`](https://github.com/nvim-treesitter/nvim-treesitter/blob/194492ac65136f5ad94e1815624cc8c2c59851c1/lua/nvim-treesitter/parsers.lua) has 319 `revision` entries: 305 full SHAs, 14 tags (e.g. `python` at `v0.25.0`).
    - Tags can be moved by the grammar repo owner.
    - `python` is in this config's parser list.
- 8 parsers use `generate = true`, which runs `tree-sitter generate` with `TREE_SITTER_JS_RUNTIME=native`, not `node`.
- Why it matters: a compromised grammar repo or moved tag would put native code into Neovim at the next `:TSUpdate` or FileType auto-install.
- Fact (code). By design, documented in the README. **Inference**: low risk (high confidence).

## Not Checked

- Force-pushes before 2024-08-02: older activity pages were not read (w1 hit HTTP 429).
- Commit signatures: `gpg` isn't installed.
- The 319 third-party grammar repos and their tarballs.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-pushes on `main` | 220 since 2024-11, last 2025-05-16 | None on `main` | 332 since 2024-08, last 2025-05-16 | w3: its list holds 332 unique events on `main`. w2 is wrong. |
| Revision pins | 305 SHAs, 14 tags | Pinned | All full SHAs | w1: `git show HEAD:.../parsers.lua` shows 14 `v*` tags |
| Parser count | 319 | ~200 | 320 | 319 `revision =` lines |

## Sources

- [Repo](https://github.com/nvim-treesitter/nvim-treesitter)
- [Tip commit `194492a`](https://github.com/nvim-treesitter/nvim-treesitter/commit/194492ac65136f5ad94e1815624cc8c2c59851c1)
- [Force-push activity](https://github.com/nvim-treesitter/nvim-treesitter/activity?activity_type=force_push)
- [Last force-push diff](https://github.com/nvim-treesitter/nvim-treesitter/compare/9a47703a494eb80dec66b7c1ac7fe5bd0882a082...a663e6944784ca39a285348c5b7e3ac8ba14822d)
- [`parsers.lua`](https://github.com/nvim-treesitter/nvim-treesitter/blob/194492ac65136f5ad94e1815624cc8c2c59851c1/lua/nvim-treesitter/parsers.lua), [`install.lua`](https://github.com/nvim-treesitter/nvim-treesitter/blob/194492ac65136f5ad94e1815624cc8c2c59851c1/lua/nvim-treesitter/install.lua)
- [Org repositories](https://github.com/orgs/nvim-treesitter/repositories)
