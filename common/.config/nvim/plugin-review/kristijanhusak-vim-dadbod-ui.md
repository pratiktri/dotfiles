# kristijanhusak/vim-dadbod-ui

Reviewed 2026-12-14 at [`0295f03`](https://github.com/kristijanhusak/vim-dadbod-ui/commit/0295f0360f9f6eace055a4897e1b288ac1a6722d) on `master`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), DeepSeek V4.1 Flash (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: every force-push is the owner amending a README, a one-word typo or a CI branch, and no loader files, hidden code or network calls appear anywhere in history.

| Check | Result |
| --- | --- |
| Owner and repo | Same owner since [`2081a56`](https://github.com/kristijanhusak/vim-dadbod-ui/commit/2081a56) (2020-03-20). No redirect, not a fork |
| Force-pushes | 3 on `master`, 22 on the old `fix/tests` branch, all by the owner, all benign |
| History signatures | No loader files, hidden code, `_0x`, Ethereum addresses or `folderOpen` in any commit |
| Files outside Lua | Vimscript only at the tip, plus `run.sh` (test runner), `.themisrc` and the CI workflow |
| Risky calls | `systemlist('env')` and `db#systemlist`, both documented |
| Downloads | None from plugin code. `run.sh` clones 3 test dependencies (manual or CI use only) |

## Findings

### Force-pushes to `master` were small owner amends

- Source: the [force-push activity page](https://github.com/kristijanhusak/vim-dadbod-ui/activity?activity_type=force_push), 25 entries, all by `kristijanhusak`.
- 2024-05-15: [`4b69543`](https://github.com/kristijanhusak/vim-dadbod-ui/commit/4b69543463688b40322a5a41740c983ae1fe32c4) -> [`e274ac6`](https://github.com/kristijanhusak/vim-dadbod-ui/commit/e274ac6a2315b2edefee0c9859e84b8fc2307bfd) -> [`13955c2`](https://github.com/kristijanhusak/vim-dadbod-ui/commit/13955c23fe11a294d23fa0e40757030b7a131565).
    - Judge check: `git diff --stat 4b69543 13955c2` gives `README.md | 8 +++++---`.
- 2025-01-03: [`c0e33f0`](https://github.com/kristijanhusak/vim-dadbod-ui/commit/c0e33f0bb2eadd274a0e4c89027adae82684ab2d) -> [`b4b95e0`](https://github.com/kristijanhusak/vim-dadbod-ui/commit/b4b95e04fcd71c7787673b2a165221d681d06171).
    - Judge check: `autoload/db_ui/notifications.vim | 2 +-` (`end` -> `endif`, per w2 and w3).
- Each "before" SHA is dropped from `master` (`merge-base --is-ancestor` exit 1), as expected for an amend.
- **Inference**: normal amends of fresh commits. High confidence.

### 22 force-pushes to `fix/tests` on 2024-05-01

- All by the owner, 11:08Z to 12:38Z, ending at [`c456075`](https://github.com/kristijanhusak/vim-dadbod-ui/commit/c456075a54c58ac89f03044b1d45374b15d48e8f) "ci: Fix tests".
- Judge check: all 22 "after" SHAs are fetchable. None has a loader file, JS, Python, `package.json`, long-whitespace code, `_0x`, an Ethereum address, `folderOpen`, `curl` or `wget`.
- `c456075` is an ancestor of `master` (exit 0). Its extra files were 2 plenary specs and a `Makefile`, later removed in `ab83371` "tests: Remove unused plenary tests".
- **Inference**: the owner iterating on CI. High confidence.

### Contributor-recreated merge [`e8bcd3f`](https://github.com/kristijanhusak/vim-dadbod-ui/commit/e8bcd3ffde62d051b1a1152d8e5a5c45be4898ce)

- "Merge pull request #264", author Kristijan Husak 2025-01-03 +0000, committer Cezary Pukownik 2025-01-25 +0100.
- It is the only commit in history whose author and committer zones differ.
- Judge check: compared with the real merge [`65454e2`](https://github.com/kristijanhusak/vim-dadbod-ui/commit/65454e2011c029922c2c972d63f8bf04282de033), it adds only 30 lines in `autoload/db_ui/schemas.vim` and `autoload/db_ui/table_helpers.vim` (ClickHouse SQL).
- It reached `master` through [PR #304](https://github.com/kristijanhusak/vim-dadbod-ui/pull/304), merged by the owner as [`f4d37b7`](https://github.com/kristijanhusak/vim-dadbod-ui/commit/f4d37b7312ae6489e5c04bee654ca521baac188a).
- **Inference**: a contributor rebuilt a merge in his fork. Not worm-like. High confidence.

### Risky-call hits at the tip

- [`autoload/db_ui.vim:318`](https://github.com/kristijanhusak/vim-dadbod-ui/blob/0295f0360f9f6eace055a4897e1b288ac1a6722d/autoload/db_ui.vim#L318): `systemlist('env')`, a fallback for `environ()` to read `DB_UI_*` connection variables.
- [`autoload/db_ui/schemas.vim:270`](https://github.com/kristijanhusak/vim-dadbod-ui/blob/0295f0360f9f6eace055a4897e1b288ac1a6722d/autoload/db_ui/schemas.vim#L270): `db#systemlist`, which runs schema queries through vim-dadbod.
- The 2 `http://` hits are comment headers in `notifications.vim`.
- [`run.sh`](https://github.com/kristijanhusak/vim-dadbod-ui/blob/0295f0360f9f6eace055a4897e1b288ac1a6722d/run.sh) clones vim-themis, vim-dadbod and vim-dotenv, then runs themis. It's not a lazy.nvim `build` hook. Fact.

### Latest push

- [PR #360](https://github.com/kristijanhusak/vim-dadbod-ui/pull/360) by a third party, merged by the owner on 2026-12-01 as `0295f03`.
- It adds `ftplugin/jq.vim` mappings, docs and a test (per w3). Fast-forward from `afd0781`.

## Not Checked

- Commit signatures: `gpg` isn't installed.
- The owner's other repos: the investigators read them only from API user events, which the current rules forbid. The judge didn't re-check the owner's repositories page.
- Old branches `async`, `lynx-motions`, `rename-buffer` and `table-helpers`: covered only by the investigators' `--all` history greps.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-pushes | None | 3 on `master`, 22 on `fix/tests` | Same as w2 | w2/w3: the activity page lists all 25 |
| `fix/tests` fate | - | Deleted, abandoned plenary move | Final tip is an ancestor of `master` | w3: `c456075` is in `master`, plenary removed later |

## Sources

- Repo: https://github.com/kristijanhusak/vim-dadbod-ui
- Force-push activity: https://github.com/kristijanhusak/vim-dadbod-ui/activity?activity_type=force_push
- Tip: https://github.com/kristijanhusak/vim-dadbod-ui/commit/0295f0360f9f6eace055a4897e1b288ac1a6722d
- PRs: [#264](https://github.com/kristijanhusak/vim-dadbod-ui/pull/264), [#304](https://github.com/kristijanhusak/vim-dadbod-ui/pull/304), [#360](https://github.com/kristijanhusak/vim-dadbod-ui/pull/360)
