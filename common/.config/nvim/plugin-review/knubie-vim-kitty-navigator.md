# knubie/vim-kitty-navigator

Reviewed 2026-12-14 at [`c40c7d6`](https://github.com/knubie/vim-kitty-navigator/commit/c40c7d6181fa44fade771980952c60c1d89c28ea) on `master`.
Judge: Claude Opus 5.5. Investigators: w1 (GLM 5.3 Flash), w2 (DeepSeek V4.1 Flash), w3 (Claude Opus 5.5).

## Verdict

**Clean**: one Vimscript file that runs only `kitten @` with fixed arguments, and the force-pushes changed only README text.

| Check | Result |
| --- | --- |
| Owner and repo | Same owner `knubie` since 2018-12-26, not a fork |
| Force-pushes | 1 on `master` (2026-03-23, one README line). 4 on `kitty_30` (2023-12-11, README only) |
| History signatures | No loader files, hidden whitespace code or Ethereum addresses in any of 41 commits |
| Files outside Lua | `plugin/kitty_navigator.vim` and docs. 3 kitty kittens (`.py`) in history, all deleted |
| Risky calls | 1 `system()` running `kitten @` for kitty remote control. Documented |
| Downloads | None |

## Findings

### One force-push to master, README wording only

- The [force-push activity page](https://github.com/knubie/vim-kitty-navigator/activity?activity_type=force_push) (w3's saved copy) lists `refs/heads/master` [`9d260b2`](https://github.com/knubie/vim-kitty-navigator/commit/9d260b224aa22d24ee98d1d1cfd703fae21497d4) -> [`e17e635`](https://github.com/knubie/vim-kitty-navigator/commit/e17e63582341c3ae6bf3dcec0eab274da88353ee).
- Judge check: `git merge-base --is-ancestor 9d260b2 e17e635` exits 1, so history was rewritten.
- Judge check: `git diff --stat 9d260b2 e17e635` gives `README.md | 2 +-`.
- Fact: the owner amended their own latest commit. No code changed.

### Side branch `kitty_30` force-pushed 4 times (2023)

- The activity page lists `413c78b` -> `d36a9d9` -> `0c670fa` -> `59bf13f` -> [`20abf86`](https://github.com/knubie/vim-kitty-navigator/commit/20abf8613aa228a5def1ae02cd9da0f2d210352a), 4 entries on `refs/heads/kitty_30`.
- Judge check: `git diff --stat 413c78b 20abf86` gives `README.md | 20 +++++++++++---------` only.
- The final `20abf86` is in `master`'s history.
- **Inference** (high confidence): the owner polishing a PR branch. No worm pattern.

### Old author date on `435b42b`

- [`435b42b`](https://github.com/knubie/vim-kitty-navigator/commit/435b42b39b0c264dbf87170d775f91d5d13fc4b3): author date 2024-11-19 -0300, committer date 2026-03-21 +0900, both Matthew Steedman (judge-checked).
- Diff per w1, w2 and w3: deletes `pass_keys.py`, switches `kitty @` to `kitten @`, adds `set-user-vars IS_VIM` calls.
- **Inference** (high confidence): an old local branch rebased in 2026. The content is harmless.

### Plugin behaviour (context)

- [`plugin/kitty_navigator.vim`](https://github.com/knubie/vim-kitty-navigator/blob/c40c7d6181fa44fade771980952c60c1d89c28ea/plugin/kitty_navigator.vim#L31-L43): `s:KittyCommand` builds `['kitten', '@', ...]` and calls `system()`.
- On Neovim the command is a list, so no shell runs.
- On Vim older than 9.2.0250 it is joined into a shell string. Only the user's own `g:kitty_navigator_password` could inject there. Not a red flag.
- Runs `set-user-vars IS_VIM=true` at load, and on `VimLeavePre`, `VimSuspend`, `VimResume` and navigation.
- Judge check: every file ever added is `.gitignore`, `License.md`, `README.md`, `doc/kitty-navigator.txt`, `plugin/kitty_navigator.vim`, `get_layout.py`, `neighboring_window.py`, `pass_keys.py`.
- Judge check: `git log --all -G'[ \t]{200,}\S'` and a grep of all revisions for `0x` + 40 hex, `_0x`, `curl`, `wget`, `eval` found nothing.

## Not Checked

- Repo and owner events: not fetched this round (GitHub API banned). The activity page copy covered force-pushes.
- Commit signature validity: `gpg` isn't installed.
- PR and issue discussions, apart from PR #59 metadata that w2 read through the API.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-pushes | None seen, activity page not read | 1 on `master`, 4 on `kitty_30` | Same as w2 | w2/w3: confirmed in the saved activity page and by `git diff` |
| Full SHA of `504032c` | `504032c92492...` | `504032c138261b...` | Same as w2 | w2/w3: `git rev-parse` gives `504032c138261b10b281a1d83b2d47078e4566df` |
| Full SHA of `2aafc20` | `2aafc20907551e...` | `2aafc20a0a4eb3...` | Not given | w2: `git rev-parse` gives `2aafc20a0a4eb3efa757db51868a2ab181e88690`. w1's SHAs were wrong |

## Sources

- [Repo](https://github.com/knubie/vim-kitty-navigator)
- [Force-push activity](https://github.com/knubie/vim-kitty-navigator/activity?activity_type=force_push)
- Commits: [`c40c7d6`](https://github.com/knubie/vim-kitty-navigator/commit/c40c7d6181fa44fade771980952c60c1d89c28ea), [`e17e635`](https://github.com/knubie/vim-kitty-navigator/commit/e17e63582341c3ae6bf3dcec0eab274da88353ee), [`9d260b2`](https://github.com/knubie/vim-kitty-navigator/commit/9d260b224aa22d24ee98d1d1cfd703fae21497d4), [`435b42b`](https://github.com/knubie/vim-kitty-navigator/commit/435b42b39b0c264dbf87170d775f91d5d13fc4b3), [`504032c`](https://github.com/knubie/vim-kitty-navigator/commit/504032c138261b10b281a1d83b2d47078e4566df), [`2aafc20`](https://github.com/knubie/vim-kitty-navigator/commit/2aafc20a0a4eb3efa757db51868a2ab181e88690), [`20abf86`](https://github.com/knubie/vim-kitty-navigator/commit/20abf8613aa228a5def1ae02cd9da0f2d210352a)
- [`plugin/kitty_navigator.vim`](https://github.com/knubie/vim-kitty-navigator/blob/c40c7d6181fa44fade771980952c60c1d89c28ea/plugin/kitty_navigator.vim)
