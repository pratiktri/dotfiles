# folke/persistence.nvim

Reviewed 2026-12-14 at [`b20b2a7`](https://github.com/folke/persistence.nvim/commit/b20b2a7887bd39c1a356980b45e03250f3dce49c) on `main`.
Judge: Claude Opus 5.5. Investigators: w1 (Claude Opus 5.5), w2 (GLM 5.3 Flash).

## Verdict

**Clean**: no red flags in any commit, no force-push on `main`, and the only subprocess call is the documented `git branch --show-current` lookup.

| Check | Result |
| --- | --- |
| Owner and repo | Same owner (folke) since 2021-07-02, not a fork, no redirect |
| Force-pushes | 26, all by `github-actions[bot]` on release-please and docs PR branches, none on `main` |
| History signatures | No loader files, hidden code or `folderOpen` in any of 99 commits |
| Files outside Lua | None: only Lua, docs, lint configs and `.github/` templates and workflows |
| Risky calls | 1 `vim.fn.systemlist("git branch --show-current")`, documented |
| Downloads | None |

## Details

### Owner and repo

- Repo page shows `"isFork":false`, created 2021-07-02 (w1, w2).
- First commit [`8b32094`](https://github.com/folke/persistence.nvim/commit/8b32094) (2021-07-02) is by Folke Lemaitre.
- Authors are Folke, GitHub Actions bots, and 11 outside contributors with 1 merged PR each (w1).
- Judge check: `git ls-remote` `HEAD` = `b20b2a7887bd...`, same as the clone tip.

### Force-pushes

- The [force-push activity page](https://github.com/folke/persistence.nvim/activity?activity_type=force_push) lists 26 events.
- Judge check, from the page's embedded data:
    - Pusher: `github-actions[bot]` for all 26.
    - `release-please--branches--main`: 11.
    - `create-pull-request/patch`: 9.
    - `release-please--branches--main--components--persistence.nvim`: 6.
- None is on `main`.
- w1 diffed 3 "before" SHAs ([`4ac7fb8`](https://github.com/folke/persistence.nvim/commit/4ac7fb8), [`692fce4`](https://github.com/folke/persistence.nvim/commit/692fce4), [`e9f1189`](https://github.com/folke/persistence.nvim/commit/e9f1189)): only changelog, docs, Lua and lint configs.
- All 10 tags are ancestors of `main` (w1).
- Commit metadata shows no old author date on a late push (w1, w2).

### History signatures

- Judge check: no file ever added under `.vscode/`, named `init`, `*.bat`, `android/service`, `public/fonts`, `*.js`, `*.ts`, `*.py` or `package.json`.
- Judge check: `git log --all -G '[ \t]{200,}\S'` is empty.
- Judge check: no Ethereum address or `_0x` names on any branch or tag.
- [`.gitignore`](https://github.com/folke/persistence.nvim/blob/main/.gitignore) has no worm entries (w1).

### Risky calls

- [`lua/persistence/init.lua:141`](https://github.com/folke/persistence.nvim/blob/b20b2a7887bd39c1a356980b45e03250f3dce49c/lua/persistence/init.lua#L141): `vim.fn.systemlist("git branch --show-current")`.
    - Backs the documented `branch = true` option.
    - Judge check: the only hit for `system|jobstart|io.popen|os.execute|loadstring|curl|http` in `lua/`.
- `M.load` sources session files from `stdpath("state")/sessions/`, written by `:mksession`. That's the plugin's core feature, and the files aren't from the repo.

### Repo-only notes (no effect on users)

- [`bug_report.yml`](https://github.com/folke/persistence.nvim/blob/main/.github/ISSUE_TEMPLATE/bug_report.yml) has the standard lazy.nvim repro snippet that fetches `folke/lazy.nvim` bootstrap. It runs only if a reporter runs it by hand (w2).
- [`pr.yml`](https://github.com/folke/persistence.nvim/blob/main/.github/workflows/pr.yml) and [`labeler.yml`](https://github.com/folke/persistence.nvim/blob/main/.github/workflows/labeler.yml) use `pull_request_target` with reusable workflows from [`folke/github`](https://github.com/folke/github). They run on GitHub CI, not on user machines (w2).

## Not Checked

- Commit signatures: `gpg` isn't installed.
- The reusable workflows in [`folke/github`](https://github.com/folke/github): they run in GitHub Actions only.

## Investigators

| Point | w1 | w2 | Ruling |
| --- | --- | --- | --- |
| Force-push page | 26, all bot, none on `main` | Unreadable, not checked | w1 confirmed by the judge from the page data |

## Sources

- Repo: https://github.com/folke/persistence.nvim
- Tip: https://github.com/folke/persistence.nvim/commit/b20b2a7887bd39c1a356980b45e03250f3dce49c
- Force-pushes: https://github.com/folke/persistence.nvim/activity?activity_type=force_push
- Code: https://github.com/folke/persistence.nvim/blob/main/lua/persistence/init.lua
- Issue template: https://github.com/folke/persistence.nvim/blob/main/.github/ISSUE_TEMPLATE/bug_report.yml
