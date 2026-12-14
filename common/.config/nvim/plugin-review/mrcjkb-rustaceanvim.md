# mrcjkb/rustaceanvim

Reviewed 2026-12-13 at [`df10b90`](https://github.com/mrcjkb/rustaceanvim/commit/df10b902a13c4dc4283370c8b1f894dee52c4c7f) on `main`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), Claude Opus 5.5 (w3). Kimi K3.1 Pro (w2) failed without a report.

## Verdict

**Clean**: no worm signatures appear in any commit, the only force-push to `main` is a 2-line amend by the owner, and every process call serves a documented feature.

| Check | Result |
| --- | --- |
| Owner and repo | Same owner since the hard fork from rust-tools.nvim in Oct 2023. No redirect. Not a GitHub fork. |
| Force-pushes | 1 on `main` (2026-12-11, 2-line amend). 23 small ones on the old `master`. The rest are bot or `mj/push-*` branches. |
| History signatures | No loader files, `.vscode/` or worm `.gitignore` entries in any ref. The only whitespace-run hit is generated vimdoc. |
| Files outside Lua | No JS, Python or Gradle. Only Nix, Lux/rockspec, CI YAML, docs and a Rust test fixture. |
| Risky calls | `vim.system`/`jobstart`/`io.popen` for `cargo`, `rustc`, `dot`, `pgrep` and URL openers. One `load()` for a user command. All documented. |
| Downloads | None from plugin code. `troubleshooting/minimal.lua` curls the lazy.nvim bootstrap, but it's a repro template. |

## Findings

No red flags. Notes:

### Force-push to `main` on 2026-12-11

- `8051353..e4d88b1` on `main`, pushed by `mrcjkb` ([activity](https://github.com/mrcjkb/rustaceanvim/activity?activity_type=force_push)).
- It did rewrite history. The judge ran `git merge-base --is-ancestor 8051353 main`, which exited 1.
- `git diff --stat 8051353 e4d88b1` shows 2 files and 2 insertions:
    - [`flake.nix`](https://github.com/mrcjkb/rustaceanvim/blob/df10b902a13c4dc4283370c8b1f894dee52c4c7f/flake.nix): `pre-commit.check.enable = false;`
    - [`diagnostic.lua`](https://github.com/mrcjkb/rustaceanvim/blob/df10b902a13c4dc4283370c8b1f894dee52c4c7f/lua/rustaceanvim/commands/diagnostic.lua): a `---@param` annotation
- Both versions have the same author, `Marc Jakobi`, at `+0100`. The committer time moved from 19:50 to 20:00, and the base [`280c3ec`](https://github.com/mrcjkb/rustaceanvim/commit/280c3eceb0c37987fa72bbc3aa74665839480a6b) didn't change.
- Fact: a benign amend by the owner.

### Stray `package.json` on old `master` (2025-11-03)

- [`ad4a4fb`](https://github.com/mrcjkb/rustaceanvim/commit/ad4a4fb6) added `package.json` and `package-lock.json` alongside the release-please manifest.
- The force-push to [`e2ace72`](https://github.com/mrcjkb/rustaceanvim/commit/e2ace725) kept only `.release-please-manifest.json`.
- `package.json` has one dependency, `release-please`, and no `scripts`. The lock file has no install hooks and no non-npmjs `resolved` URLs.
- Fact: a cleanup, not a loader.

### Risky calls

- [`ftplugin/rust.lua:105`](https://github.com/mrcjkb/rustaceanvim/blob/df10b902a13c4dc4283370c8b1f894dee52c4c7f/ftplugin/rust.lua#L105): `load('return ' .. ra_settings_str)` parses the arguments of the `:RustAnalyzer config {...}` command, which the user types.
- [`crate_graph.lua:53`](https://github.com/mrcjkb/rustaceanvim/blob/df10b902a13c4dc4283370c8b1f894dee52c4c7f/lua/rustaceanvim/commands/crate_graph.lua#L53): `io.popen` runs `dot` for `:RustLsp crateGraph`. Backends must be in an allowlist.
- [`troubleshooting/minimal.lua:3`](https://github.com/mrcjkb/rustaceanvim/blob/df10b902a13c4dc4283370c8b1f894dee52c4c7f/troubleshooting/minimal.lua#L3): curls folke's lazy.nvim bootstrap. It's a manual repro script that plugin code never requires.
- No HTTP requests from plugin code. The judge's grep for `curl`, `wget` and socket use found only the line above and a comment.

### Version this config runs

- [`code-lsp.lua`](../lua/plugins/code-lsp.lua) pins `version = "^8"`, so the highest tag is [`v8.0.5`](https://github.com/mrcjkb/rustaceanvim/commit/f69c85a955b9a83d495e3dc8d43adb6364a0b765).
- `v8.0.5` is an ancestor of `main` (`merge-base --is-ancestor` exited 0).
- w3 found the same calls at that tag, plus an `io.popen(binary .. ' --version')` in `health.lua`.

### Owner's other repos

- 6 repos were updated within 25 min on 2026-12-13.
- w3 found these were scheduled `flake.lock` updates by `github-actions[bot]` and an upstream neovim sync. The same pattern repeats on other days.
- Fact (from w3's bare clones): routine automation.

## Not Checked

- Commit signatures: `gpg` isn't installed.
- Moved or re-pointed tags: the activity pages list only branch pushes.
- The before-SHA `bc777c9` of the `mj/push-zktqsrmwuuux` rewrite can't be fetched. That branch isn't on `main`.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| `8051353` is an ancestor of `main` | Yes (exit 0) | - | No (exit 1) | w3. The judge got exit 1, so it's a rewrite, but the diff is benign. |
| Owner since | 2023 | - | Hard fork Oct 2023 | They agree. The history starts with simrat39's rust-tools.nvim (2021). |
| Old `master` force-pushes | Not mentioned | - | 23 small ones | w3. The judge spot-checked the `package.json` one. |

## Sources

- Repo: https://github.com/mrcjkb/rustaceanvim
- Force-push activity: https://github.com/mrcjkb/rustaceanvim/activity?activity_type=force_push
- Owner repos: https://github.com/mrcjkb?tab=repositories&sort=updated
- Upstream: https://github.com/simrat39/rust-tools.nvim
- Commits: [`df10b90`](https://github.com/mrcjkb/rustaceanvim/commit/df10b902a13c4dc4283370c8b1f894dee52c4c7f), [`8051353`](https://github.com/mrcjkb/rustaceanvim/commit/8051353018fc023b4a854542cc9b681e1aa98350), [`e4d88b1`](https://github.com/mrcjkb/rustaceanvim/commit/e4d88b13044dc23b37805a12a09a3f4125dc3641), [`ad4a4fb`](https://github.com/mrcjkb/rustaceanvim/commit/ad4a4fb6), [`e2ace72`](https://github.com/mrcjkb/rustaceanvim/commit/e2ace725), [`f69c85a`](https://github.com/mrcjkb/rustaceanvim/commit/f69c85a955b9a83d495e3dc8d43adb6364a0b765)
- Release: https://github.com/mrcjkb/rustaceanvim/releases/tag/v8.0.5
