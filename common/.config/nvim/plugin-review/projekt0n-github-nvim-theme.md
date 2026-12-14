# projekt0n/github-nvim-theme

Reviewed 2026-12-13 at [`c106c94`](https://github.com/projekt0n/github-nvim-theme/commit/c106c9472154d6b2c74b74565616b877ae8ed31d) on `main`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), Kimi K3.1 Pro (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: no pushes since 2024-12-31 and no force-push to `main`. No commit has loader files or hidden code. The Lua only writes and loads its own compiled highlight cache.

| Check | Result |
| --- | --- |
| Owner and repo | `projekt0n` org since 2021-06-21, not a fork, not archived |
| Force-pushes | None to `main` (all time). 19 to side branches, by a bot or the maintainer |
| History signatures | No loader files, `.vscode`, JS/Python, hidden whitespace or Ethereum addresses in 620 commits |
| Files outside Lua | `package.json` (data dep, no scripts), `scripts/diagnose`, `Makefile`, CI workflows |
| Risky calls | `loadstring`/`loadfile`/`dofile` on its own cache. `git clone` in `test/init.lua` only |
| Downloads | None at runtime |

## Findings

No red flags. Notes:

### Force-pushes on side branches only

- The [force-push activity](https://github.com/projekt0n/github-nvim-theme/activity?activity_type=force_push) has 19 entries and `hasNextPage:false`. None are on `main`.
    - 16 to `update-color-primitives` by `github-actions[bot]`, 2023-06 to 2024-04.
    - 2 to `ci` and 1 to `fix-transparent-floats` by `tmillr`, 2024-07.
- The last bot rewrite, [`5d2d465`](https://github.com/projekt0n/github-nvim-theme/commit/5d2d4654092cf994536e8da43fcd726264556df8), only touches generated `palette/primitives/*.lua` files and npm version pins.
- **Inference** (high confidence): these rewrites come from the [primitives workflow](https://github.com/projekt0n/github-nvim-theme/blob/c106c9472154d6b2c74b74565616b877ae8ed31d/.github/workflows/update-color-primitives.yml) and normal branch work. They don't match the loader-swapping pattern.

### Tip commit zone mismatch

- [`c106c94`](https://github.com/projekt0n/github-nvim-theme/commit/c106c9472154d6b2c74b74565616b877ae8ed31d) has author zone `-0600` and committer `GitHub <noreply@github.com>` with zone `-0800`. Both have the same epoch, `1735641120`.
- It is the squash merge of [PR #366](https://github.com/projekt0n/github-nvim-theme/pull/366): 5 lines in `treesitter.lua` plus a CHANGELOG line.
- It is the only commit in history with differing zones.
- **Inference** (high confidence): a normal web-UI merge, not a rewrite.

### Compiled cache uses `loadstring` and `dofile`

- [`lib/compiler.lua` L90-L113](https://github.com/projekt0n/github-nvim-theme/blob/c106c9472154d6b2c74b74565616b877ae8ed31d/lua/github-theme/lib/compiler.lua#L90-L113) builds `nvim_set_hl` code from the palette and user config, then `loadstring`s it and writes bytecode to the cache.
- `dofile` runs only on a compile error, to show the error from a file the plugin just wrote.
- [`init.lua` L88](https://github.com/projekt0n/github-nvim-theme/blob/c106c9472154d6b2c74b74565616b877ae8ed31d/lua/github-theme/init.lua#L88) `loadfile`s that cache. This is the documented `:GithubThemeCompile` feature, with no external input.

## Not Checked

- Repo and org events: the window holds only Watch/Fork events. No PushEvents, which matches `pushed_at` 2024-12-31.
- The GPG signature on `c106c94` wasn't checked locally because `gpg` isn't installed. The GitHub API reports it as verified (w2).
- PR head refs (`refs/pull/*`) weren't fetched. They aren't shipped to users.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-push activity page | Needs sign-in, not viewed | 19 entries, none on `main` | 19 entries, none on `main` | w2/w3: the cached page lists 19 side-branch entries, `hasNextPage:false` |

## Sources

- [Repo](https://github.com/projekt0n/github-nvim-theme) and [metadata](https://api.github.com/repos/projekt0n/github-nvim-theme)
- [Repo events](https://api.github.com/repos/projekt0n/github-nvim-theme/events?per_page=100) and [org events](https://api.github.com/orgs/projekt0n/events)
- [Force-push activity](https://github.com/projekt0n/github-nvim-theme/activity?activity_type=force_push)
- [Tip commit `c106c94`](https://github.com/projekt0n/github-nvim-theme/commit/c106c9472154d6b2c74b74565616b877ae8ed31d) and [PR #366](https://github.com/projekt0n/github-nvim-theme/pull/366)
- [`package.json`](https://github.com/projekt0n/github-nvim-theme/blob/c106c9472154d6b2c74b74565616b877ae8ed31d/package.json)
