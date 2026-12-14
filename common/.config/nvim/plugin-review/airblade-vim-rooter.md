# airblade/vim-rooter

Reviewed 2026-12-14 at [`51402fb`](https://github.com/airblade/vim-rooter/commit/51402fb77c4d6ae94994e37dc7ca13bec8f4afcc) on `master`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), DeepSeek V4.1 Flash (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: a single Vimscript file whose only shell call is an opt-in `git check-ignore`, with no rewritten history and no loader files in any commit.

| Check | Result |
| --- | --- |
| Owner and repo | Same owner (`airblade`, Andy Stewart), not a fork, not archived |
| Force-pushes | None on the activity page, all time |
| History signatures | No loader files, hidden code or worm `.gitignore` entries in any of 134 commits |
| Files outside Lua | No Lua at all. Only Vimscript, docs and a test runner [`test/test`](https://github.com/airblade/vim-rooter/blob/51402fb77c4d6ae94994e37dc7ca13bec8f4afcc/test/test) |
| Risky calls | 1 `system()` for `git check-ignore`, off by default |
| Downloads | None |

## Findings

No red flags. Notes:

### Tip commits authored by a contributor, committed by the owner 8 days later

- [`b0e7f42`](https://github.com/airblade/vim-rooter/commit/b0e7f4203f405a0b920a42b09b6af431f9441730) and [`51402fb`](https://github.com/airblade/vim-rooter/commit/51402fb77c4d6ae94994e37dc7ca13bec8f4afcc): author Ivan Shapovalov, `2024-09-17 +0300`.
- Committer: Andy Stewart `<boss@airbladesoftware.com>`, `2024-09-25 09:48:47 +0100`. Same email and zone as the owner's own commits, e.g. [`4a0df2f`](https://github.com/airblade/vim-rooter/commit/4a0df2f1b0f3d69e8f7e19afe464a7c3a7af89a2).
- [PR #141](https://github.com/airblade/vim-rooter/pull/141) head `480518a` has the same tree as `master`: `6d45c2b` (checked with `git rev-parse`).
- Why it matters: a differing author date and zone is a rewritten-commit sign.
- **Inference**, high confidence: the owner applied a contributor's PR. This is not a history rewrite.

### `system()` call

- [`plugin/rooter.vim#L173`](https://github.com/airblade/vim-rooter/blob/51402fb77c4d6ae94994e37dc7ca13bec8f4afcc/plugin/rooter.vim#L173): `git -C <dir> check-ignore -q -- <file>`, both arguments go through `shellescape()`.
- It runs only when `g:rooter_ignore` is set. The default is `0` ([L54-55](https://github.com/airblade/vim-rooter/blob/51402fb77c4d6ae94994e37dc7ca13bec8f4afcc/plugin/rooter.vim#L54-L55)).
- It is documented in [README "Ignored files"](https://github.com/airblade/vim-rooter/blob/51402fb77c4d6ae94994e37dc7ca13bec8f4afcc/README.mkd#ignored-files).
- The other calls are `execute g:rooter_cd_cmd fnameescape(dir)` ([L272](https://github.com/airblade/vim-rooter/blob/51402fb77c4d6ae94994e37dc7ca13bec8f4afcc/plugin/rooter.vim#L272)) and `doautocmd User RooterChDir` ([L275](https://github.com/airblade/vim-rooter/blob/51402fb77c4d6ae94994e37dc7ca13bec8f4afcc/plugin/rooter.vim#L275)).

### Other facts

- Only 9 files ever existed (`git log --all --name-only`): `.gitignore`, `LICENCE`, `README.mkd`, `doc/rooter.txt`, `plugin/rooter.vim` and 4 files under `test/`.
- [`.gitignore`](https://github.com/airblade/vim-rooter/blob/51402fb77c4d6ae94994e37dc7ca13bec8f4afcc/.gitignore) holds only `doc/tags` and `test/*.log`.
- A grep of every commit for long whitespace runs, `_0x`, Ethereum addresses and `eval(` found no hits.
- `git ls-remote` shows `master` at `51402fb`, the commit reviewed. Branch `ignore` (`4a0df2f`) is an ancestor of `master`.

## Not Checked

- Commit signatures: no commit is signed (`%G?` = `N`), so authorship rests on email and zone consistency.
- Owner and repo events: the investigators read them from the GitHub API under an older rule set. This judge didn't recheck them because the API is now off-limits. The force-push activity page covers all time.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-push page | JS-rendered, unconfirmed | Empty, all time | Empty, all time | Empty: page embeds `"items":[]` and `"timePeriod":"all"` |
| Commit count | 134 | 134 (136 in Not Checked) | 134 | 134 (`git rev-list --all --count`) |
| `system()` opt-in | Not mentioned | Opt-in, default `0` | Opt-in | Opt-in, default `0` at L54-55 |
| Files outside Vimscript | None | Only `test/*` | `test/test` bash runner | `test/test` exists. Test-only, not loaded by the plugin manager |

## Sources

- Repo: https://github.com/airblade/vim-rooter
- Tip commit: https://github.com/airblade/vim-rooter/commit/51402fb77c4d6ae94994e37dc7ca13bec8f4afcc
- Merged PR: https://github.com/airblade/vim-rooter/pull/141
- Force-push activity: https://github.com/airblade/vim-rooter/activity?activity_type=force_push
- Bare clones: `/tmp/plugin-review/airblade-vim-rooter/w2/vim-rooter.git`, `/tmp/plugin-review/airblade-vim-rooter/w3/vim-rooter.git`
