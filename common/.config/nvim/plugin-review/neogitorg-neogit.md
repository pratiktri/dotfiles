# NeogitOrg/neogit

Reviewed 2026-12-13 at [`cfc69008`](https://github.com/NeogitOrg/neogit/commit/cfc6900807fdd7b0da77dfdb4ecba8a3cb06ed9e) on `master`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), Kimi K3.1 Pro (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: a Lua git UI whose process calls run `git` or a user-configured pager, with no worm signatures in any commit and only one old, benign `master` force-push.

| Check | Result |
| --- | --- |
| Owner and repo | Not a fork. Moved from TimUntersberger to the org in July 2023 |
| Force-pushes | One on `master`, 2023-07-10, benign. The rest on feature branches |
| History signatures | No loader files, hidden code, `folderOpen`, Ethereum addresses or worm `.gitignore` entries |
| Files outside Lua | Vimscript `ftplugin/`/`syntax/`, Ruby specs, `Makefile`, `lefthook.yml`, CI. No JS, Python or Gradle |
| Risky calls | `vim.system`/`jobstart` for `git`, the `log_pager` option and the `GIT_EDITOR` nvim client |
| Downloads | None at runtime. Test-only dependency clones in [`spec/support/dependencies.rb`](https://github.com/NeogitOrg/neogit/blob/cfc6900807fdd7b0da77dfdb4ecba8a3cb06ed9e/spec/support/dependencies.rb) |

## Findings

### One force-push to `master` in 2023

- The [force-push activity](https://github.com/NeogitOrg/neogit/activity?activity_type=force_push) lists `refs/heads/master` reset on 2023-07-10 from [`ae3dbe5`](https://github.com/NeogitOrg/neogit/commit/ae3dbe54723b3e214d2c0b8dc432a74d21deb69f) (Cameron) to [`1b6edb5`](https://github.com/NeogitOrg/neogit/commit/1b6edb56e8c754494be1564912d33e50ddd8a023) (Tei Roberts, "chore: remove notify for old remote after move").
- Judge check: `1b6edb5` is an ancestor of the reviewed tip.
- Judge check: the 130-file diff adds only Lua, docs, Vimscript `ftplugin/`/`syntax/` files and `tests/minimal-init.nvim`.
- Its only download line is a CI `wget` of the official Neovim nightly from `github.com/neovim/neovim/releases`.
- No long lines, `eval(`, `runOn` or Ethereum addresses in the added lines.
- It falls in the same week as the org move and a series of `tmp-master` force-pushes on 2023-07-04.
- **Inference** (high confidence): routine history cleanup during the repo move, not the worm pattern.

### Commits with test identity on `master`

- 4 commits on 2026-10-13 have author and committer `tester <test@example.com>`, zone `+0200`:
    - [`44a9b2f2`](https://github.com/NeogitOrg/neogit/commit/44a9b2f2d3ea9bd5f4235f08b8ffc9cf2eb7dd77), [`75f96d15`](https://github.com/NeogitOrg/neogit/commit/75f96d1514a4f9f0e0886ba056b5fd3651182125), [`0a3f58c2`](https://github.com/NeogitOrg/neogit/commit/0a3f58c21725434fd8eebd02136854a96070936b), [`fb6a5625`](https://github.com/NeogitOrg/neogit/commit/fb6a56256174e28d8bb1c05a3172712d5c7b0ec5).
- The identity matches the repo's own test setup in [`spec/support/context/git.rb`](https://github.com/NeogitOrg/neogit/blob/cfc6900807fdd7b0da77dfdb4ecba8a3cb06ed9e/spec/support/context/git.rb).
- Judge check: the [`master` activity](https://github.com/NeogitOrg/neogit/activity?ref=master) shows `CKolkey` as the pusher, as a normal push.
- Judge check: the added lines are a help-text fix, a diff-buffer file limit, a base-branch lookup via `git reflog`/`git name-rev`, and `---@param` annotations.
- `0a3f58c2` was reverted by Cameron in [`832a2db0`](https://github.com/NeogitOrg/neogit/commit/832a2db084ac25c2801fd73a3fab58f3c82ed2ec).
- **Inference** (high confidence): the maintainer committed with a leaked test git config. Not malicious.

## Not Checked

- Commit signatures: `gpg` isn't installed in the review environment.
- Runtime behaviour: no plugin or test code was run, per Agent Rules.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-push to `master` | Activity page unreadable | One, 2023-07-10 | None | w2. Event confirmed in w2's activity capture and the clone. w3 only paged back to December 2025 |
| Handover commit | [`2de09534`](https://github.com/NeogitOrg/neogit/commit/2de09534a25993550f3aa2abf4c05d2496e55b94) | [`88cf2800`](https://github.com/NeogitOrg/neogit/commit/88cf280044297d6de4d5c618abe59625d612e9fc) | Not named | Both real. `2de09534` (Tei Roberts) is the move. `88cf2800` (OKURA Masafumi, merged via GitHub) updates the README |
| `tester` commits | Not mentioned | Not mentioned | Benign | w3. Confirmed above |

## Sources

- Repo: https://github.com/NeogitOrg/neogit
- Reviewed tip: https://github.com/NeogitOrg/neogit/commit/cfc6900807fdd7b0da77dfdb4ecba8a3cb06ed9e
- Force-pushes: https://github.com/NeogitOrg/neogit/activity?activity_type=force_push
- Pushes to `master`: https://github.com/NeogitOrg/neogit/activity?ref=master
- Move commit: https://github.com/NeogitOrg/neogit/commit/2de09534a25993550f3aa2abf4c05d2496e55b94
- Old-owner redirect: https://github.com/TimUntersberger/neogit
- Org repositories: https://github.com/NeogitOrg?tab=repositories
- Process calls: [`lua/neogit/process.lua`](https://github.com/NeogitOrg/neogit/blob/cfc6900807fdd7b0da77dfdb4ecba8a3cb06ed9e/lua/neogit/process.lua), [`lua/neogit/lib/git/diff.lua`](https://github.com/NeogitOrg/neogit/blob/cfc6900807fdd7b0da77dfdb4ecba8a3cb06ed9e/lua/neogit/lib/git/diff.lua), [`lua/neogit/client.lua`](https://github.com/NeogitOrg/neogit/blob/cfc6900807fdd7b0da77dfdb4ecba8a3cb06ed9e/lua/neogit/client.lua)
