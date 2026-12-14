# mfussenegger/nvim-lint

Reviewed 2026-12-13 at [`232133d`](https://github.com/mfussenegger/nvim-lint/commit/232133d6aac0863e839abd81260c37da4c03f051) on `master`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), Kimi K3.1 Pro (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: same owner since 2021, `master` has never been force-pushed, and the only process spawning is the documented linter runner.

| Check | Result |
| --- | --- |
| Owner and repo | Same owner since 2021-02-14, not a fork. GitHub is now a mirror of the owner's Codeberg repo |
| Force-pushes | None on `master` (all time). 52 on feature branches, all by the owner |
| History signatures | No loader files, hidden whitespace code, `folderOpen` or obfuscation in any of 589 commits |
| Files outside Lua | [`spec/both.py`](https://github.com/mfussenegger/nvim-lint/blob/232133d6aac0863e839abd81260c37da4c03f051/spec/both.py) and [`spec/loop.py`](https://github.com/mfussenegger/nvim-lint/blob/232133d6aac0863e839abd81260c37da4c03f051/spec/loop.py) test fixtures, CI configs, rockspec |
| Risky calls | 1 linter `uv.spawn` and 3 `vim.fn.system` calls (`golangci-lint`, `go`, `git`). All documented |
| Downloads | None |

## Findings

### Development moved to Codeberg, GitHub is a mirror

- [`5259819`](https://github.com/mfussenegger/nvim-lint/commit/5259819fe849c978935281d1cab4bd26b375ab0f) (2026-06-17) changed the README clone URL to Codeberg.
- [`68452c0`](https://github.com/mfussenegger/nvim-lint/commit/68452c0c957bbdf5c647a92886677dd104010ec4) states that GitHub is only a mirror.
- The owner's usual email, `f.mathias@zignar.net`, authored and committed both commits.
- Recent merges such as the tip `232133d` are committed as `mfussenegger@noreply.codeberg.org`.
- **Inference** (high confidence): this is a benign move to another host by the same owner, not a handover.

### Some linters prefer project-local executables

- [`eslint.lua`](https://github.com/mfussenegger/nvim-lint/blob/232133d6aac0863e839abd81260c37da4c03f051/lua/lint/linters/eslint.lua#L9) and other linters run `./node_modules/.bin/*` or `vendor/bin/*` from the cwd when present.
- The README's [Security section](https://github.com/mfussenegger/nvim-lint/blob/232133d6aac0863e839abd81260c37da4c03f051/README.md#L87) documents this risk. [`ad83c4c`](https://github.com/mfussenegger/nvim-lint/commit/ad83c4c2ca2c4fcaac37b89d8783beb61120120e) added it.
- This config's linters (`hadolint`, `markdownlint`, `ruff`, `sqruff`, `yamllint`, `codespell`) all use a plain `cmd` resolved through `$PATH`.
- Fact: this is intended design, not malicious, and it doesn't affect this config.

## Not Checked

- Codeberg wasn't contacted because only GitHub hosts are reachable. So it's unverified whether the Codeberg history matches the mirror.
- The repo events feed (17 events, 2026-11-14 to 2026-12-11) has no `PushEvent`, probably because of mirror syncs. The activity page covered this gap.
- Commits are unsigned (`%G?` = `N`).

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Commit count | 586 | 589 | 589 | Both right: 586 on `master`, 589 including the `ci` and `gha` branches |
| `vim.fn.system` calls | 2 | 3 | 3 | 3: `git grep` finds 2 in `golangcilint.lua` and 1 in `vulture.lua` |
| Feature-branch force-pushes | not counted | 52 | 30 (first page) | 52 across both cached activity pages, none on `master` |
| Force-push check on `master` | events only | activity page | activity page with ref filter, 0 items | No `master` force-push |

## Sources

- Repo: https://github.com/mfussenegger/nvim-lint
- Force-push activity: https://github.com/mfussenegger/nvim-lint/activity?activity_type=force_push
- `master` force-pushes: https://github.com/mfussenegger/nvim-lint/activity?ref=master&activity_type=force_push
- API: `repos/mfussenegger/nvim-lint`, `repos/mfussenegger/nvim-lint/events`, `users/mfussenegger/events/public` (cached in `/tmp/plugin-review/mfussenegger-nvim-lint/api/`)
- Commits: [`232133d`](https://github.com/mfussenegger/nvim-lint/commit/232133d6aac0863e839abd81260c37da4c03f051), [`5259819`](https://github.com/mfussenegger/nvim-lint/commit/5259819fe849c978935281d1cab4bd26b375ab0f), [`68452c0`](https://github.com/mfussenegger/nvim-lint/commit/68452c0c957bbdf5c647a92886677dd104010ec4), [`ad83c4c`](https://github.com/mfussenegger/nvim-lint/commit/ad83c4c2ca2c4fcaac37b89d8783beb61120120e)
