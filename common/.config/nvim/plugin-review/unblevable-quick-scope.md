# unblevable/quick-scope

Reviewed 2026-12-14 at [`6cee1d9`](https://github.com/unblevable/quick-scope/commit/6cee1d9e0b9ac0fbffeb538d4a5ba9f5628fabbc) on `master`.
Judge: Claude Opus 5.5. Investigators: w1 (GLM 5.3 Flash), w2 (DeepSeek V4.1 Flash), w3 (Claude Opus 5.5).

## Verdict

**Clean**: pure Vimscript highlighter with no shell, job, network or download code, and no red flag in any commit on any ref.

| Check | Result |
| --- | --- |
| Owner and repo | `unblevable` repo since 2015, not a fork, not archived |
| Force-pushes | Activity page lists none (`"items":[]`) |
| History signatures | No loader files, hidden code, Ethereum strings or worm `.gitignore` entries in any of 203 commits |
| Files outside Vimscript | Only [`.github/workflows/release.yml`](https://github.com/unblevable/quick-scope/blob/master/.github/workflows/release.yml) (LuaRocks upload in CI) |
| Risky calls | None. `execute` only builds mappings, highlights and `autocmd User` |
| Downloads | None |

## Findings

No red flags. Notes:

### Code at the tip

- 9 files: 3 Vimscript files, README, help page, LICENSE, `.editorconfig`, `.gitignore`, one workflow.
- Judge check: `git grep` for `execute|timer_start|eval|http` in `*.vim` at the tip.
    - Every `execute` builds `highlight`, `nnoremap`/`nunmap`, `<Plug>` mappings, `autocmd User` or `set verbose`.
    - The only timer is `timer_start(g:qs_delay, Cb)` at [autoload/quick_scope.vim:87](https://github.com/unblevable/quick-scope/blob/master/autoload/quick_scope.vim#L87), for the documented highlight delay.
- [`.gitignore`](https://github.com/unblevable/quick-scope/blob/master/.gitignore) holds only `NOTES.md`, `*.profile`, `doc/tags`.
- `release.yml` runs `nvim-neorocks/luarocks-tag-release@v5` on `v*` tags and PRs, in GitHub Actions only.

### History

- Judge check: every path ever in history (12) is Vimscript, docs, config or the workflow.
    - One is a Vim backup, `autoload/quick_scope.vim~`, added in [`574e021`](https://github.com/unblevable/quick-scope/commit/574e021) and removed in [`3716404`](https://github.com/unblevable/quick-scope/commit/3716404).
    - Neovim doesn't source `~` files.
- Judge check: `git grep` over all 203 commits in w1's clone (branches, tags, PR refs) for `folderOpen`, `_0x....`, 40-hex `0x` addresses, 150+ whitespace runs, `jobstart`, `system(`, `systemlist`, `termopen`, `curl`, `wget`, `loadstring`, `io.popen`, `os.execute`, `libcall`: no hits.
- Tip [`6cee1d9`](https://github.com/unblevable/quick-scope/commit/6cee1d9e0b9ac0fbffeb538d4a5ba9f5628fabbc) by Bradford Smith merges [`161edf6`](https://github.com/unblevable/quick-scope/commit/161edf6439cae26e5af6a6de6289cd84c6a4e710) (NewComer00, a Vim 8.0 vararg fix).
    - w2 verified its GPG signature with `gpgv` against [bradford-smith94.gpg](https://github.com/bradford-smith94.gpg). Not re-checked by the judge.

### Commit metadata

- [`053885d`](https://github.com/unblevable/quick-scope/commit/053885dbd36782eb64ab1f20639e7804fd44dcd8): author Xiao-Ou Zhang 2016-12-28 -0500, committer Bradford Smith 2017-09-14 -0400 (judge-checked).
- [`7944fae`](https://github.com/unblevable/quick-scope/commit/7944faefffb8496ee7401f52526f5d23eb27f980): Bannerets, author 2020-11-10, committer 2020-11-23, both +0000 (judge-checked).
- [`f2b6043`](https://github.com/unblevable/quick-scope/commit/f2b6043e04d9ef05205c8953e389304a4c1946f2) and [`e04cf80`](https://github.com/unblevable/quick-scope/commit/e04cf80f6078e718abb5efa9921835c6726376eb): committer `GitHub`, PR merges in the web UI.
- None is a branch tip, and none adds a loader file.
- **Inference** (high confidence): contributor patches applied or rebased later, not worm-style amends.

## Not Checked

- Force-pushes before the 90-day events window: the events feed is empty because the last push (2025-06-26) is older. Only the activity page covers it, and it listed none.
- Contributor GPG signatures other than the tip: keys not fetched (w2), `gpg` missing (w3).
- The LuaRocks upload secret in CI: GitHub-side, doesn't affect lazy.nvim installs.
- Repo and owner metadata comes from the investigators' GitHub API caches, made under the older rules. The judge didn't call the API.

## Investigators

| Point | w1 | w2 | Ruling |
| --- | --- | --- | --- |
| Full SHAs of `053885d` and `7944fae` | `053885dd07a8...`, `7944fae71996...` | `053885dbd367...`, `7944faefffb8...` | w2. `git rev-parse` in w3's clone gives w2's SHAs. w1's full SHAs are wrong. |
| Commit count | 203 | 187 | Both right for their clones: 183 on `master`, 187 on branches and tags, 203 with PR refs. |
| "Owner since" | 2011 | 2015 | 2011 is the account, 2015 the repo. Not a concern. |
| Force-push activity page | "No event list" | Client-rendered, not checked | w3: cached page has `"activityList":{"items":[]}` (judge-checked). |

## Sources

- Repo: [unblevable/quick-scope](https://github.com/unblevable/quick-scope)
- Tip: [`6cee1d9`](https://github.com/unblevable/quick-scope/commit/6cee1d9e0b9ac0fbffeb538d4a5ba9f5628fabbc)
- Force-push activity: [activity?activity_type=force_push](https://github.com/unblevable/quick-scope/activity?activity_type=force_push)
- Signing key: [bradford-smith94.gpg](https://github.com/bradford-smith94.gpg)
- Bare clones: `/tmp/plugin-review/unblevable-quick-scope/w1/quick-scope.git` (all refs and PR refs), `/tmp/plugin-review/unblevable-quick-scope/w3/qs.git`
