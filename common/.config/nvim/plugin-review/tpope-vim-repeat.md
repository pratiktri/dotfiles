# tpope/vim-repeat

Reviewed 2026-12-14 at [`6584602`](https://github.com/tpope/vim-repeat/commit/65846025c15494983dafe5e3b46c8f88ab2e9635) on `master`.
Judge: Claude Opus 5.5. Investigators: w1 (Claude Opus 5.5), w2 (GLM 5.3 Flash).

## Verdict

**Clean**: one Vimscript file with no shell, network or eval calls, and a linear history with no force-pushes or loader files.

| Check | Result |
| --- | --- |
| Owner and repo | tpope's own repo since 2009, not a fork, no redirect |
| Force-pushes | None: 4 normal pushes on the activity page, all 2024-07 |
| History signatures | No loader files or hidden code in any commit |
| Files outside Lua | Only `README.markdown` and `autoload/repeat.vim` |
| Risky calls | None. 3 `feedkeys()` calls, the plugin's core feature |
| Downloads | None |

## Details

### Owner and repo

- [tpope/vim-repeat](https://github.com/tpope/vim-repeat) is Tim Pope's own repo, not a fork (w1, w2).
- Judge check: `git ls-remote` `HEAD` = `65846025c154...`, same as the clone tip.
- Owner's recent repo updates are spread over 2024-12 to 2026-11, no burst ([repos](https://github.com/tpope?tab=repositories&sort=updated), w1, w2).

### Files

- Tip tree: [`README.markdown`](https://github.com/tpope/vim-repeat/blob/65846025c15494983dafe5e3b46c8f88ab2e9635/README.markdown) and [`autoload/repeat.vim`](https://github.com/tpope/vim-repeat/blob/65846025c15494983dafe5e3b46c8f88ab2e9635/autoload/repeat.vim) (judge check).
- Every file ever added: those 2 plus `.github/FUNDING.yml` (judge check).
- `.github/FUNDING.yml` was removed in [`4bac219`](https://github.com/tpope/vim-repeat/commit/4bac219cc0956c2470d9db366327962ff7844830) (w1).

### Risky calls

- Judge check: `git grep` for `system(`, `jobstart`, `termopen`, `curl`, `wget`, `http`, `eval(`, `execute`, `feedkeys` at tip.
    - [`autoload/repeat.vim:111-114`](https://github.com/tpope/vim-repeat/blob/65846025c15494983dafe5e3b46c8f88ab2e9635/autoload/repeat.vim#L111-L114): 3 `feedkeys()` calls that replay the sequence set by `repeat#set()`.
    - [`autoload/repeat.vim:43`](https://github.com/tpope/vim-repeat/blob/65846025c15494983dafe5e3b46c8f88ab2e9635/autoload/repeat.vim#L43): `execute` inside a comment with an example mapping.
    - `http` hits are only README links.

### Push history

- Judge check, from the saved [activity page](https://github.com/tpope/vim-repeat/activity): 4 entries, all `"pushType":"push"`, 2024-07-07 to 2024-07-08.
- w1: `git merge-base --is-ancestor` holds for all 4 before/after pairs.
- The [force-push filter](https://github.com/tpope/vim-repeat/activity?activity_type=force_push) is empty (w1, w2).

### Commit metadata

- Tip [`6584602`](https://github.com/tpope/vim-repeat/commit/65846025c15494983dafe5e3b46c8f88ab2e9635): Tim Pope, author 17:22 and committer 17:25 on 2024-07-08, both `-0400` (judge check).
- Older zone mismatches ([`1b82cad`](https://github.com/tpope/vim-repeat/commit/1b82cad), [`070ee90`](https://github.com/tpope/vim-repeat/commit/070ee90)) are 2017-2018 PR merges (w1).
    - **Inference** (high confidence): GitHub merges keeping the contributor's zone.
- Refs: `master`, branch [`no-feedkeys`](https://github.com/tpope/vim-repeat/commit/6882b00defee0ba074a448046482ed157bc5147b) (1 commit, 2012), tags `v1.0`-`v1.2`.

### Signature greps

All empty (judge check, all refs):
- `git log --all -G '[ \t]{200,}\S'` and `git log --all -S folderOpen`.
- Ethereum-style addresses and `_0x` names.

## Not Checked

- Pushes before 2024-07-07 aren't on the activity page, so older force-pushes can't be ruled out from GitHub. The history is linear and the tags `v1.0`-`v1.2` are unchanged.
- Commits are unsigned. Normal for this repo, not a finding.

## Investigators

| Point | w1 | w2 | Ruling |
| --- | --- | --- | --- |
| Commit count | 56 | 55 | Both right: 55 on `master`, 56 on all refs (judge check, the extra one is `no-feedkeys`) |

## Sources

- Repo: https://github.com/tpope/vim-repeat
- Tip: https://github.com/tpope/vim-repeat/commit/65846025c15494983dafe5e3b46c8f88ab2e9635
- Activity: https://github.com/tpope/vim-repeat/activity
- Force-pushes: https://github.com/tpope/vim-repeat/activity?activity_type=force_push
- Owner repos: https://github.com/tpope?tab=repositories&sort=updated
- Bare clones: `/tmp/plugin-review/tpope-vim-repeat/w1/repo.git`, `/tmp/plugin-review/tpope-vim-repeat/w2/vim-repeat.git`
