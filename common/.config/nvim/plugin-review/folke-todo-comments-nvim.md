# folke/todo-comments.nvim

Reviewed 2026-12-14 at [`31e3c38`](https://github.com/folke/todo-comments.nvim/commit/31e3c38ce9b29781e4422fc0322eb0a21f4e8668) on `main`.
Judge: Claude Opus 5.5. Investigators: w1 (Claude Opus 5.5), w2 (GLM 5.3 Flash). w3 (Qwen3.8 27B) failed with no report.

## Verdict

**Clean**: `main` was never force-pushed, no commit adds loader files or hidden code, and the only process the plugin starts is the documented `rg` search.

| Check | Result |
| --- | --- |
| Owner and repo | Same owner (folke) since 2021-05-10, not a fork, no redirect |
| Force-pushes | 28 on the activity page, all on bot branches, none on `main` |
| History signatures | No loader files, hidden whitespace code or `folderOpen` in any commit |
| Files outside Lua | Docs, CI YAML, lint configs, and [`plugin/todo.vim`](https://github.com/folke/todo-comments.nvim/blob/31e3c38ce9b29781e4422fc0322eb0a21f4e8668/plugin/todo.vim) (user commands only) |
| Risky calls | 1 `plenary.job` call running the configured search command (default `rg`) |
| Downloads | None, no build hook |

## Findings

No findings.

Checked notes:

- [`search.lua:72`](https://github.com/folke/todo-comments.nvim/blob/31e3c38ce9b29781e4422fc0322eb0a21f4e8668/lua/todo-comments/search.lua#L72) runs `Job:new({ command = command, args = args, ... })`. The args are `search.args` plus the keyword regex and cwd. This is the documented search feature.
    - Judge check: `git grep -E 'Job:new|vim\.fn\.system|jobstart|vim\.system|io\.popen|os\.execute|loadstring|load\(' HEAD -- lua plugin` hits only this line.
- [`bug_report.yml:66`](https://github.com/folke/todo-comments.nvim/blob/31e3c38ce9b29781e4422fc0322eb0a21f4e8668/.github/ISSUE_TEMPLATE/bug_report.yml#L66) contains `load(vim.fn.system("curl -s https://raw.githubusercontent.com/folke/lazy.nvim/main/bootstrap.lua"))()`.
    - It is the standard lazy.nvim repro snippet in the issue template, and the plugin never loads it.
    - Judge check: `git grep -n curl HEAD` hits only this line.
- Force-pushes on the [activity page](https://github.com/folke/todo-comments.nvim/activity?activity_type=force_push) went to `release-please--branches--main` (8), `release-please--branches--main--components--todo-comments.nvim` (11) and `create-pull-request/patch` (9).
    - These are release-please and create-pull-request bot branches, and the bots rebuild them by design.
    - w1 fetched all before/after SHAs. Their diffs touch only `CHANGELOG.md`, docs, Lua and config files.
- Author/committer time gaps are GitHub-web PR merges and one 2021 contributor rebase ([`2273076`](https://github.com/folke/todo-comments.nvim/commit/2273076)).
- `.gitignore` has no worm entries. `foo.*` and `tt.*` are scratch patterns.
- Judge check: `git log --all --diff-filter=A --name-only` shows no `.vscode/`, root `init`, `.bat`, `.js`, `.py`, `package.json` or Gradle file in any commit.

## Not Checked

- Force-pushes before 2023-03-26: the activity page doesn't go further back.
- Commit signatures: `gpg` isn't installed in the sandbox.
- w3's findings: w3 timed out without writing a report.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-pushes per release-please branch | 8 on `...main`, 11 on `...components...` | 7 and 12 | No report | w1 is right: both saved `fp.html` pages show 8 and 11 refs. The total of 28 and the verdict don't change. |

## Sources

- Repo: https://github.com/folke/todo-comments.nvim
- Tip commit: https://github.com/folke/todo-comments.nvim/commit/31e3c38ce9b29781e4422fc0322eb0a21f4e8668
- Force-pushes: https://github.com/folke/todo-comments.nvim/activity?activity_type=force_push
- Activity: https://github.com/folke/todo-comments.nvim/activity
- Release: https://github.com/folke/todo-comments.nvim/releases/tag/v1.5.0
- Owner repos: https://github.com/folke?tab=repositories&sort=updated
