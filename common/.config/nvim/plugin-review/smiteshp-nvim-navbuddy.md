# SmiteshP/nvim-navbuddy

Reviewed 2026-12-14 at [`6ad04b7`](https://github.com/SmiteshP/nvim-navbuddy/commit/6ad04b7269d6f3f8f6c1aa044af39c23dc3ceaac) on `master`.
Judge: Claude Opus 5.5. Investigators: w1 (GLM 5.3 Flash), w2 (DeepSeek V4.1 Flash), w3 (Claude Opus 5.5).

## Verdict

**Clean**: upstream never carried fork code, has no force-pushes, and its Lua is unchanged since 2024-05-19. Its README pointed to the infected fork from 2025-05-01 until 2026-12-13.

| Check | Result |
| --- | --- |
| Owner and repo | `SmiteshP` since 2023-03-20, not a fork |
| Force-pushes | None, all time (activity page, force-push filter) |
| History signatures | No loader files, hidden code, obfuscation or Ethereum addresses in any of 144 commits |
| Files outside Lua | Only `README.md`, `LICENSE.md`, `doc/navbuddy.txt`, `.gitignore`, `.github/FUNDING.yml` |
| Risky calls | None in any `.lua` at tip |
| Downloads | None |

## Findings

### README pointed to the infected fork for 19 months

- [`a34786c`](https://github.com/SmiteshP/nvim-navbuddy/commit/a34786c77a528519f6b8a142db7609f6e387842d) (2025-05-01, "New maintainer") added a "This project has moved" notice linking [hasansujon786/nvim-navbuddy](https://github.com/hasansujon786/nvim-navbuddy).
- [`6ad04b7`](https://github.com/SmiteshP/nvim-navbuddy/commit/6ad04b7269d6f3f8f6c1aa044af39c23dc3ceaac) (2026-12-13, "Update README.md") removed it, after [issue #111](https://github.com/SmiteshP/nvim-navbuddy/issues/111).
- Both commits touch only `README.md`, author `smiteshpatil2010@gmail.com`, committer `GitHub` (web editor).
- `git diff --stat f22bac9 HEAD` gives `README.md | 1 +`: no code change since [`f22bac9`](https://github.com/SmiteshP/nvim-navbuddy/commit/f22bac988f2dd073601d75ba39ea5636ab6e38cb) (2024-05-19).
- The fork's `master` [`373d81c`](https://github.com/hasansujon786/nvim-navbuddy/commit/373d81c739dc558f13c51dcce79e4458a71d2b1a) holds `.vscode/ini` and `.vscode/tasks.json`, author zone `+0600`, committer zone `-0700`. See [navbuddy-deepdive.md](./navbuddy-deepdive.md).
- Why it matters: users who followed the notice installed the infected fork.
- This config installs `SmiteshP/nvim-navbuddy` ([code-generic.lua](../lua/plugins/code-generic.lua), line 165), so it isn't affected. Fact.

## Details

- Pushes on `master` ([activity](https://github.com/SmiteshP/nvim-navbuddy/activity)): `f34237e -> f22bac9 -> a34786c -> 6ad04b7`, each `before` the previous `after`.
- Force-push filter page: `"items":[]`, `"timePeriod":"all"`.
- Commit metadata: `git log --all` shows 0 commits with differing author and committer zones.
- Largest author-to-committer gap is about 3 days, on April 2023 commits such as `b48404f` (normal rebase).
- Branches: `master` (142 commits), `hidden` (`ef1dede`, 2023), `reparse` (`bc63f34`, 2023). Same 9 paths in all.
- History grep for 40-hex addresses, `_0x`, `folderOpen`, `config.bat` and 200+ whitespace runs: no hits beyond README text about "node" (tree nodes).
- `.gitignore` holds only `doc/tags`.
- No `plugin/`, `ftdetect/` or `after/` directory: nothing runs until `require("nvim-navbuddy")`.

## Not Checked

- GPG signatures: no local `gpg`, and the GitHub API is off limits for this run. w2 and w3 report `verification.verified: true` from an earlier API read.
- Owner's other repos for push bursts: needs the API.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-push history | Not checked, said activity page needs login | None, all time | None, all time | None: cached force-push page shows `"items":[]`, `"timePeriod":"all"` |
| Lua last changed | Not stated | Not stated | 2024-05-19 | 2024-05-19: `git log -1 -- lua/` gives `06525d0` |

## Sources

- [Repo](https://github.com/SmiteshP/nvim-navbuddy), [activity](https://github.com/SmiteshP/nvim-navbuddy/activity), [force-push activity](https://github.com/SmiteshP/nvim-navbuddy/activity?activity_type=force_push)
- Commits: [`6ad04b7`](https://github.com/SmiteshP/nvim-navbuddy/commit/6ad04b7269d6f3f8f6c1aa044af39c23dc3ceaac), [`a34786c`](https://github.com/SmiteshP/nvim-navbuddy/commit/a34786c77a528519f6b8a142db7609f6e387842d), [`f22bac9`](https://github.com/SmiteshP/nvim-navbuddy/commit/f22bac988f2dd073601d75ba39ea5636ab6e38cb)
- [Issue #111](https://github.com/SmiteshP/nvim-navbuddy/issues/111)
- Infected fork: [hasansujon786/nvim-navbuddy at `373d81c`](https://github.com/hasansujon786/nvim-navbuddy/commit/373d81c739dc558f13c51dcce79e4458a71d2b1a)
