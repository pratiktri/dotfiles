# MunifTanjim/nui.nvim

Reviewed 2026-12-13 at [`10fc361`](https://github.com/MunifTanjim/nui.nvim/commit/10fc361835c856ba4233ef5ea135b919bf3dce97) on `main`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), Kimi K3.1 Pro (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: a pure Lua UI library with no process, network or dynamic-code calls at runtime, and each of the 4 force-pushes to `main` is a small, harmless amend by the owner.

| Check | Result |
| --- | --- |
| Owner and repo | Same owner since 2021-07-09, not a fork, not archived |
| Force-pushes | 4 to `main` (2023-05 to 2026-08), all harmless amends |
| History signatures | No loader files, hidden code, `folderOpen` or Ethereum addresses in any commit |
| Files outside Lua | CI workflows, 3 dev shell scripts, a plenary test patch, tool configs, rockspec |
| Risky calls | None in `lua/`. One `git rev-parse` in [`tests/init.lua`](https://github.com/MunifTanjim/nui.nvim/blob/10fc361835c856ba4233ef5ea135b919bf3dce97/tests/init.lua#L16) |
| Downloads | None at runtime. [`scripts/test.sh`](https://github.com/MunifTanjim/nui.nvim/blob/10fc361835c856ba4233ef5ea135b919bf3dce97/scripts/test.sh) clones plenary.nvim for dev tests |

## Findings

No red flags. The force-pushes were checked by hand:

| Pushed (UTC) | Before -> after | Change (judge `git diff`) |
| --- | --- | --- |
| 2026-08-15 | [`f06be7c`](https://github.com/MunifTanjim/nui.nvim/commit/f06be7c6767221e4ec19526eed5ed8ad31a43677) -> [`d664907`](https://github.com/MunifTanjim/nui.nvim/commit/d6649077369bb7090735942ee4af1f0462353264) | `ci.yml` gets an `apt-get install -y libreadline-dev` step, twice |
| 2024-01-04 | [`2cb4e08`](https://github.com/MunifTanjim/nui.nvim/commit/2cb4e08cc44016ae8711e9b44d8674f36522cf46) -> [`cbfb97c`](https://github.com/MunifTanjim/nui.nvim/commit/cbfb97c443da3a46a4c610f37c07686788a11cf2) | Drops a decimal-size feature (READMEs, 1 line in `utils/init.lua`, tests) |
| 2023-12-03 | [`ace7247`](https://github.com/MunifTanjim/nui.nvim/commit/ace724775a621bbe05f2b979646f26d9545b6c53) -> [`1d044af`](https://github.com/MunifTanjim/nui.nvim/commit/1d044afde83e73c56de8e176615a4a6e7c8cf0e3) | `tests/init.lua` packpath `.testcache` -> `.tests` |
| 2023-05-27 | [`db2e3d6`](https://github.com/MunifTanjim/nui.nvim/commit/db2e3d694d42f32074cb19daa4ded4bfc7955ec9) -> [`2b27325`](https://github.com/MunifTanjim/nui.nvim/commit/2b2732528e4a79eb8542568bd51d25f710395bd6) | 1-line `README.md` change |

- In all 4 pairs, `git merge-base --is-ancestor` returned 1, so each was a rewrite.
- None adds a loader, an exec call or a network call.
- Other force-pushes hit feature branches and the release-please bot branch.
- Dropped snapshots contain [`lua/nui/table/init.ts`](https://github.com/MunifTanjim/nui.nvim/blob/1b958945564b14561ce2798c4c8e396e7408e268/lua/nui/table/init.ts). The judge confirmed it holds only TypeScript type definitions for a table UI prototype.
- Committer zones differ from author zones only where the owner (`+0600`) or GitHub (`+0000`) merged contributor commits. This is normal.

## Not Checked

- GPG signatures: `gpg` is not installed.
- The GitHub Actions used by CI, e.g. `MunifTanjim/luver-action`. They run on GitHub, not on this machine.
- Commits dropped from feature branches were not all fetched. w2 scanned 226 of them and found nothing.
- Nothing was executed, as the safety rules require.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-pushes to `main` | None (events window only) | 4, harmless | 4, harmless | 4, harmless. w1 did not read the activity log. Judge checked all 4 diffs |
| `init.ts` in dropped commits | Not mentioned | Harmless prototype | Not fetched | Harmless: type definitions only |

## Sources

- [Repository](https://github.com/MunifTanjim/nui.nvim)
- [Force-push activity](https://github.com/MunifTanjim/nui.nvim/activity?activity_type=force_push), 7 pages, cached
- [Repo API](https://api.github.com/repos/MunifTanjim/nui.nvim), [repo events](https://api.github.com/repos/MunifTanjim/nui.nvim/events?per_page=100), [owner events](https://api.github.com/users/MunifTanjim/events/public?per_page=100), cached
- [`ci.yml`](https://github.com/MunifTanjim/nui.nvim/blob/10fc361835c856ba4233ef5ea135b919bf3dce97/.github/workflows/ci.yml), [`publish.yml`](https://github.com/MunifTanjim/nui.nvim/blob/10fc361835c856ba4233ef5ea135b919bf3dce97/.github/workflows/publish.yml), [`plenary-353.patch`](https://github.com/MunifTanjim/nui.nvim/blob/10fc361835c856ba4233ef5ea135b919bf3dce97/scripts/plenary-353.patch)
