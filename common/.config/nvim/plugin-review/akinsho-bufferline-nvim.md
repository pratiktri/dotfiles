# akinsho/bufferline.nvim

Reviewed 2026-12-13 at [`655133c`](https://github.com/akinsho/bufferline.nvim/commit/655133c3b4c3e5e05ec549b9f8cc2894ac6f51b3) on `main`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), Kimi K3.1 Pro (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: same owner since 2020, no force-push to `main`, no loader files or hidden code in any commit, and no shell or network calls in plugin code.

| Check | Result |
| --- | --- |
| Owner and repo | Same owner (`akinsho`) since 2020-05, not a fork, no redirect, not archived |
| Owner's other repos | No push burst. Latest: `dotfiles` (2026-12), `toggleterm.nvim` (2025-03) |
| Force-pushes | 41 on the activity page, none on `main`. 38 bot pushes on the release-please branch, 3 owner pushes on feature branches |
| History signatures | No loader files, hidden whitespace code, `folderOpen`, `_0x` names or Ethereum addresses in 865 commits |
| Files outside Lua | Only `.github/` YAML, `.gitignore`, `.luarc.json`, `stylua.toml`, `LICENSE`, docs |
| Risky calls | 0 in `lua/`. 1 `vim.fn.system` `git clone` in [`tests/minimal_init.lua`](https://github.com/akinsho/bufferline.nvim/blob/655133c3b4c3e5e05ec549b9f8cc2894ac6f51b3/tests/minimal_init.lua), test-only |
| Downloads | None at runtime or install |

## Findings

No red flags. Notes:

### Force-pushes are routine

- 38 pushes by `github-actions[bot]` to `release-please--branches--main--components--bufferline.nvim`, 2023-04 to 2024-10: release PR refreshes.
- 3 pushes by `akinsho` on feature branches, diffs checked by the judge in the clone:
    - `dev` 2023-03-21: [`7dba3dd`](https://github.com/akinsho/bufferline.nvim/commit/7dba3dd05f2e66f7b1acb2a395a1ee1695004d4a) -> [`e20aac7`](https://github.com/akinsho/bufferline.nvim/commit/e20aac7c3ab2fcbe59172e530f02e4ab24a3cacc): 1 line in `.github/workflows/test.yaml`, test init path.
    - `feature/group-close-except` 2023-05-03: [`7f99c14`](https://github.com/akinsho/bufferline.nvim/commit/7f99c144ed092d462c82a008a838f19cad6d8c1a) -> [`ebfc1ed`](https://github.com/akinsho/bufferline.nvim/commit/ebfc1ed7f0b2b88f22d0772802f24682f0aa6e95): `CHANGELOG.md`, `doc/bufferline.txt`.
    - `refactor/improve-offsets` 2023-08-02: [`aa0b1d7`](https://github.com/akinsho/bufferline.nvim/commit/aa0b1d7b31cd31e71335ef1bb217f2bbf4a867e4) -> [`13a959d`](https://github.com/akinsho/bufferline.nvim/commit/13a959d64fcea261461c6aa1daaec8eaa80d5f25): `lua/bufferline/offset.lua` only.
- Fact.

### One commit with an old author date

- [`3b57867`](https://github.com/akinsho/bufferline.nvim/commit/3b5786739287dda7747f61d31a06f96b956c2ca5): authored 2024-06-27 +0100, committed 2025-01-14 +0000, both by Akin Sowemimo.
- Diff: type annotations in `lua/bufferline/types.lua` only.
- **Inference** (high confidence): a local commit rebased before push, harmless.

### Low activity

- Last push 2025-01-14, the bot release 4.9.1 at the tip.
- Matters only as a low-maintenance sign, not a compromise sign.

### Test and CI downloads

- `tests/minimal_init.lua` clones [plenary.nvim](https://github.com/nvim-lua/plenary.nvim) and [nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons), unpinned.
- [`ci.yaml`](https://github.com/akinsho/bufferline.nvim/blob/655133c3b4c3e5e05ec549b9f8cc2894ac6f51b3/.github/workflows/ci.yaml) downloads Neovim nightly.
- Neither runs when the plugin loads. Fact.

## Not Checked

- Force-pushes before 2023-03-21: the activity page starts there.
- Commit signatures: `gpg` isn't installed.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-push count | 30, 1 owner push | 41, 3 owner pushes | 41, 3 owner pushes | 41. w1 read only page 1 (30 entries), page 2 has 11 more |
| Activity window start | 2023-06-17 | 2023-03-11 (all activity) | 2023-03-21 (force-pushes) | Force-pushes from 2023-03-21. w1 missed page 2 |

## Sources

- Repo: https://github.com/akinsho/bufferline.nvim
- Owner repos: https://github.com/akinsho?tab=repositories
- Force-pushes: https://github.com/akinsho/bufferline.nvim/activity?activity_type=force_push
- All activity: https://github.com/akinsho/bufferline.nvim/activity
- Commits: [`655133c`](https://github.com/akinsho/bufferline.nvim/commit/655133c3b4c3e5e05ec549b9f8cc2894ac6f51b3), [`3b57867`](https://github.com/akinsho/bufferline.nvim/commit/3b5786739287dda7747f61d31a06f96b956c2ca5)
- Judge checks: `git grep` for `system`, `jobstart`, `popen`, `os.execute`, `curl`, `http`, `load(` in `lua/` and `plugin/` on `main` (only the word `undercurl`), `git ls-tree` of non-Lua files, `git diff --stat` of the 3 owner force-pushes.
