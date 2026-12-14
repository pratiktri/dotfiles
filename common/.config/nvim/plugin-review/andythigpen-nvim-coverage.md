# andythigpen/nvim-coverage

Reviewed 2026-12-14 at [`a939e42`](https://github.com/andythigpen/nvim-coverage/commit/a939e425e363319d952a6c35fb3f38b34041ded2) on `main`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), DeepSeek V4.1 Flash (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: a Lua-only plugin with no force-pushes, no loader files or hidden code in any commit, and only documented coverage-tool process calls.

| Check | Result |
| --- | --- |
| Owner and repo | Same owner since 2022, not a fork, last push 2024-12-18 |
| Force-pushes | None, all time, on the activity page |
| History signatures | No loader files, hidden whitespace code or crypto addresses in any of 128 commits |
| Files outside Lua | Only `README.md`, `doc/nvim-coverage.txt`, `tests/README.md`, `LICENSE`, `.gitignore` |
| Risky calls | 3 `vim.fn.jobstart` and 1 `vim.system`, all documented coverage tools |
| Downloads | None |

## Findings

None.

Notes checked by the judge:

- `git ls-remote` shows `main` at `a939e42` and `develop` at `8c5205a`, the same as the clones.
- `develop` is an ancestor of `main` (`git merge-base --is-ancestor`).
- The [force-push activity page](https://github.com/andythigpen/nvim-coverage/activity?activity_type=force_push) fetched again by the judge (HTTP 200) shows `"items":[]` with `"timePeriod":"all"`.
- The tip commit's author is Andrew Thigpen and its committer is `GitHub` (a web merge). Author date and committer date match: 2024-12-18 `-0500`.
- 72 of the 128 commits are by `andyt05@gmail.com`. The rest are contributor PRs.
- 2 commits have a committer zone that differs from the author's. Both are contributor patches the owner applied, and they touch only Lua and docs:
    - [`065fede`](https://github.com/andythigpen/nvim-coverage/commit/065fede12826e35fdee128b130c43bcb619fe73d): Dart support, `config.lua` and `languages/dart.lua`.
    - [`aec14af`](https://github.com/andythigpen/nvim-coverage/commit/aec14af6a1e8e719be0f53ae640798563749159b): Julia support, Lua and docs files.
- `git log --all --diff-filter=A` found no `.vscode/`, root `init`, `.bat`, `android/service`, `public/fonts/` or `session.py` file.
- `git log --all -G '[ \t]{200,}\S'` found nothing.
- A grep of every commit for Ethereum addresses, `_0x` names and `base64` found nothing.
- Process calls at the tip:
    - [`config.lua#L145`](https://github.com/andythigpen/nvim-coverage/blob/a939e425e363319d952a6c35fb3f38b34041ded2/lua/coverage/config.lua#L145) runs `swift test --show-codecov-path`.
    - [`julia.lua#L24`](https://github.com/andythigpen/nvim-coverage/blob/a939e425e363319d952a6c35fb3f38b34041ded2/lua/coverage/languages/julia.lua#L24) runs the configured `julia -e` CoverageTools command.
    - [`python.lua#L55`](https://github.com/andythigpen/nvim-coverage/blob/a939e425e363319d952a6c35fb3f38b34041ded2/lua/coverage/languages/python.lua#L55) runs `coverage json`, through `pipenv run` if there is a `Pipfile`.
    - [`rust.lua#L106`](https://github.com/andythigpen/nvim-coverage/blob/a939e425e363319d952a6c35fb3f38b34041ded2/lua/coverage/languages/rust.lua#L106) runs `grcov ... --token NO_TOKEN`, which writes to stdout and uploads nothing.
- The commands come from `config.opts.lang.<ft>` and run only on `:Coverage`/`:CoverageLoad`.
- There is no `plugin/` directory, so nothing runs before `require("coverage")`.
- Old test fixtures (`Makefile`, `tests/languages/*` with a stock Vite/Jest `package.json`) were removed in [`76d65bf`](https://github.com/andythigpen/nvim-coverage/commit/76d65bfcf927fa83ec799fc818ae83159c664354) and [`d7fe8db`](https://github.com/andythigpen/nvim-coverage/commit/d7fe8db2a606f301f236d7fc27a144f13b09ce96). Their scripts only ran test tools. (Investigator evidence, w2 and w3. The judge did not check this again.)

## Not Checked

- Commit signatures: all commits are unsigned, and `gpg` is not installed.
- Owner and repo metadata (fork status, account age, other repos): it came from the investigators' GitHub API calls under the older rules. The judge did not check it again because the API is now off-limits.
- Rewrites from before GitHub started recording force-push activity would not show on the activity page.
- The external tools (`coverage`, `grcov`, `julia`, `swift`) and the dependencies (`plenary`, `xmlreader`, `neotest.lib.xml`) are out of scope.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Number of `jobstart` calls | 4 | 3 | 3 | 3. `git grep` shows julia, python and rust only |
| Force-push activity page | Not checked | Empty | Empty | Empty: the judge fetched it again |
| Files outside Lua | None | Docs and `LICENSE`, `.gitignore` | Same as w2 | w2 and w3: no non-Lua code, only docs |
| Shell use by `jobstart` string commands | Not raised | Low-risk note: user config, buffer names in `--include=` | Not raised | Not a red flag. The commands come from the user's own config |

## Sources

- Repo: https://github.com/andythigpen/nvim-coverage
- Tip: https://github.com/andythigpen/nvim-coverage/commit/a939e425e363319d952a6c35fb3f38b34041ded2
- Initial commit: https://github.com/andythigpen/nvim-coverage/commit/1722b9329aff49001a8b2ef922466792c0daaf40
- Force-push activity: https://github.com/andythigpen/nvim-coverage/activity?activity_type=force_push
- Bare clone: `/tmp/plugin-review/andythigpen-nvim-coverage/w3/repo.git` and `git ls-remote`
