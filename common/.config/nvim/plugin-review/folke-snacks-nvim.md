# folke/snacks.nvim

Reviewed 2026-12-14 at [`c3c86b1f`](https://github.com/folke/snacks.nvim/commit/c3c86b1f7bd0b5da81f04d6a36b137ae50f2f44e) on `main`.
Judge: Claude Opus 5.5. Investigators: Claude Opus 5.5 (w1), GLM 5.3 Flash (w2), Qwen3.8 27B (w3).

## Verdict

**Clean**: no worm signatures in any commit, no force-push to `main`, and every process or network call belongs to a documented snack.

| Check | Result |
| --- | --- |
| Owner and repo | Same owner since the first commit (2024-11-02), not a fork, no redirect |
| Force-pushes | None on `main`. The 30 visible ones are all `github-actions[bot]` on `release-please--branches--main` |
| History signatures | No loader files, whitespace-hidden code or `folderOpen` in any of 3006 commits |
| Files outside Lua | 3 one-line shell scripts in `scripts/`, CI YAML, treesitter queries, test fixtures |
| Risky calls | Spawns `git`, `rg`, `fd`, `lazygit`, `gh`, `magick`, `curl` and others, each for a named snack |
| Downloads | Icon JSON, user image URLs, and `sqlite3.dll` on Windows only (no checksum) |

## Findings

### Unverified `sqlite3.dll` download on Windows

- [`lua/snacks/picker/util/db.lua#L22-L62`](https://github.com/folke/snacks.nvim/blob/c3c86b1f7bd0b5da81f04d6a36b137ae50f2f44e/lua/snacks/picker/util/db.lua#L22-L62) fetches `https://www.sqlite.org/2025/sqlite-dll-win-<arch>-3480000.zip` with PowerShell, then `ffi.load`s the DLL.
- The URL is pinned to SQLite 3.48.0 over HTTPS, but there is no checksum check.
- It runs only when `jit.os == "Windows"`. On Linux it loads the system `sqlite3`.
- Added in [`65907f75`](https://github.com/folke/snacks.nvim/commit/65907f75) (2025-02-03, Folke Lemaitre), and `picker.db.sqlite3_path` can override it.
- Fact. It doesn't affect this Linux config. It's a design weakness, not malice.

### Other on-demand fetches (documented)

- The icons picker uses `curl` to fetch nerd-fonts and emoji JSON from GitHub ([`icons.lua`](https://github.com/folke/snacks.nvim/blob/c3c86b1f7bd0b5da81f04d6a36b137ae50f2f44e/lua/snacks/picker/source/icons.lua)). The JSON is decoded, never executed. Fact.
- The image snack uses `curl` or `wget` for remote image URLs found in documents ([`image/convert.lua`](https://github.com/folke/snacks.nvim/blob/c3c86b1f7bd0b5da81f04d6a36b137ae50f2f44e/lua/snacks/image/convert.lua)). Fact.
- [`tests/minit.lua`](https://github.com/folke/snacks.nvim/blob/c3c86b1f7bd0b5da81f04d6a36b137ae50f2f44e/tests/minit.lua) loads the lazy.nvim bootstrap. It's part of the test harness, not the plugin. Fact.
- The only `load()` is in [`debug.lua#L180`](https://github.com/folke/snacks.nvim/blob/c3c86b1f7bd0b5da81f04d6a36b137ae50f2f44e/lua/snacks/debug.lua#L180). It runs the current buffer for `Snacks.debug.run()`. Fact.

### Author and committer time zones differ (benign)

- 126 commits on `main` have different author and committer zones.
- Judge check: all but 2 of them have committer `GitHub`, i.e. contributor PRs merged in the web UI.
- The other 2, [`379f5b59`](https://github.com/folke/snacks.nvim/commit/379f5b59) and [`d5a91e23`](https://github.com/folke/snacks.nvim/commit/d5a91e23), are auto-generated docs and release commits re-committed by Folke.
- [`b1b38bdc`](https://github.com/folke/snacks.nvim/commit/b1b38bdc), [`9ad5d537`](https://github.com/folke/snacks.nvim/commit/9ad5d537) and [`e1dc6b3b`](https://github.com/folke/snacks.nvim/commit/e1dc6b3b) (2025-10-20 to 2025-10-25) were authored at `-0700`. Folke's other commits use `+0100` or `+0200`.
- **Inference** (high confidence): these come from normal PR merges and a short trip. They don't match the worm's rewritten-tip pattern.

## Not Checked

- Force-push entries past the first 30: further pages need logged-in GraphQL. All 30 visible entries are on the release-please branch.
- Commits in folke's other repos: only update timestamps were compared (w1). No burst was found.
- GPG signature validity: `gpg` isn't installed, so only the presence of `gpgsig` headers was checked (w1).
- Bodies of the `folke/github` reusable workflows. They run on GitHub Actions, not locally.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Files outside Lua | Shell scripts, CI, fixtures | Only `scripts/*` | "None" | w1 is right: `git ls-tree` shows `scripts/*`, `.github/*`, `queries/*.scm` and `tests/image/*`. None of them run on load. |
| Zone mismatches | Only on PR merges and 3 bot commits | 124, all PR merges | Only the 3 `-0700` commits, "no committer-zone swap" | 126 on `main`: 124 by `GitHub`, plus 2 Folke re-commits of bot output. w3 understated the count. All benign. |
| Owner's other repos | Timestamps checked | Not checked | Listed as a source only | No burst seen. The commits weren't inspected. |

## Sources

- Repo: https://github.com/folke/snacks.nvim
- Tip commit: https://github.com/folke/snacks.nvim/commit/c3c86b1f7bd0b5da81f04d6a36b137ae50f2f44e
- Activity on `main`: https://github.com/folke/snacks.nvim/activity?ref=main
- Force-pushes: https://github.com/folke/snacks.nvim/activity?activity_type=force_push
- Owner repos: https://github.com/folke?tab=repositories&sort=updated
- sqlite download commit: https://github.com/folke/snacks.nvim/commit/65907f75
