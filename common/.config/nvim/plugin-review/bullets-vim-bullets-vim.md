# bullets-vim/bullets.vim

Reviewed 2026-12-14 at [`81570b9`](https://github.com/bullets-vim/bullets.vim/commit/81570b98ca44b4100b3ddcf8d9ca74b9a9b0c884) on `master`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), DeepSeek V4.1 Flash (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: one Vimscript file with no shell, network or download calls, no force-pushes, and no loader files or hidden code anywhere in history.

| Check | Result |
| --- | --- |
| Owner and repo | Org repo, not a fork, moved from `dkarter/bullets.vim` (same maintainer) |
| Force-pushes | None: the all-time force-push filter on the activity page is empty |
| History signatures | No loader files, whitespace-hidden code or Ethereum addresses in any of 295 commits |
| Files outside Lua | Only [`plugin/bullets.vim`](https://github.com/bullets-vim/bullets.vim/blob/81570b98ca44b4100b3ddcf8d9ca74b9a9b0c884/plugin/bullets.vim) runs. The rest is Lua tests, docs and dev tooling |
| Risky calls | None in `plugin/`. One `execute()` on internal strings, see below |
| Downloads | None at runtime. Tests clone plenary.nvim (CI only) |

## Findings

No red flags. Observations:

### Expression `execute()` in `s:find`

- [`plugin/bullets.vim` line 1313](https://github.com/bullets-vim/bullets.vim/blob/81570b98ca44b4100b3ddcf8d9ca74b9a9b0c884/plugin/bullets.vim#L1313) runs `execute('echon (' . l:fn . ')')`.
- Its only callers, `s:contains_type` and `s:find_by_type` (lines 453-459), build `l:fn` as `v:val.bullet_type ==# "<type>"`.
- `<type>` is always one of the literals `num`, `rom`, `abc`, `chk`, `std` (lines 210-349), never buffer text.
- Added in [`33f2e3b`](https://github.com/bullets-vim/bullets.vim/commit/33f2e3b3607da7773f0e403b1d5d837f47ba24d6) (2020-02-23, Dorian Karter).
- Fact for the code. **Inference** (high): an ordinary helper, not an injection path.
- No investigator listed this call. w3 listed the other `execute` calls (`normal!` and `autocmd` mappings).

### README points Neovim users to bullets.nvim

- [`81570b9`](https://github.com/bullets-vim/bullets.vim/commit/81570b98ca44b4100b3ddcf8d9ca74b9a9b0c884) (2026-07-16, Dorian Karter, web commit) links the Lua port [bullets-vim/bullets.nvim](https://github.com/bullets-vim/bullets.nvim).
- The port is in the same org, by the same maintainer.
- **Inference** (high): a port recommendation, not a handover.

### Dev tooling outside Neovim

- [`test/minimal_init.lua`](https://github.com/bullets-vim/bullets.vim/blob/81570b98ca44b4100b3ddcf8d9ca74b9a9b0c884/test/minimal_init.lua) and the `test` task in [`mise.toml`](https://github.com/bullets-vim/bullets.vim/blob/81570b98ca44b4100b3ddcf8d9ca74b9a9b0c884/mise.toml) clone plenary.nvim unpinned.
- `mise.toml` has `postinstall = "lefthook install"`. [`dprint.json`](https://github.com/bullets-vim/bullets.vim/blob/81570b98ca44b4100b3ddcf8d9ca74b9a9b0c884/dprint.json) loads pinned wasm from `plugins.dprint.dev`.
- Neovim and lazy.nvim never load these. They run only for a contributor in a checkout.
- Added in [`c19ff40`](https://github.com/bullets-vim/bullets.vim/commit/c19ff40d436e3456923ef3a0c71d97cd71187b3f) and [`3f667ee`](https://github.com/bullets-vim/bullets.vim/commit/3f667eeca58bd4ba411b41edefef51e7fed1a2b1), by dkarter.

### Judge checks

- `git ls-remote`: `master` is still `81570b9`.
- `git grep` for `system(`, `jobstart`, `luaeval`, `eval(`, `writefile`, `curl`, `wget`, `http` in `plugin/`: only 2 URL comments (lines 108, 423) and `l:curline`.
- `git log --all --diff-filter=A` for loader names, `.vscode`, `package.json`, `.js`, `.py`, `.bat`, Gradle: no output.
- `git log --all -G '[ \t]{200,}\S'` and `-G '0x[0-9a-fA-F]{40}'`: no output.
- w3's saved force-push activity page (filter `force_push`, `timePeriod: all`): `"items":[]`.

## Not Checked

- Commit signatures: no `gpg` in the sandbox.
- `master` push ancestry before 2024: the activity list was not paged further. The force-push filter covers all time.
- Open PR [#172](https://github.com/bullets-vim/bullets.vim/pull/172): not merged, not reviewed.
- Stale branches were covered only by `--all` history greps, not file by file.

## Investigators

| Point | w1 | w2 | Ruling |
| --- | --- | --- | --- |
| Force-pushes | Not checked (needs login) | None since 2024-01 | None all time: w3's saved force-push page has empty `items` |
| Repo age | Org created 2020 | Org created 2020 | Both true: repo created 2016 under `dkarter`, moved to the org later (w3) |
| `execute` calls | Only `normal!` / `autocmd` | Not listed | Also `execute()` at line 1313, on internal literals only (judge) |

## Sources

- https://github.com/bullets-vim/bullets.vim
- https://github.com/bullets-vim/bullets.vim/commit/81570b98ca44b4100b3ddcf8d9ca74b9a9b0c884
- https://github.com/bullets-vim/bullets.vim/commit/33f2e3b3607da7773f0e403b1d5d837f47ba24d6
- https://github.com/bullets-vim/bullets.vim/commit/3f667eeca58bd4ba411b41edefef51e7fed1a2b1
- https://github.com/bullets-vim/bullets.vim/commit/c19ff40d436e3456923ef3a0c71d97cd71187b3f
- https://github.com/bullets-vim/bullets.vim/activity?activity_type=force_push
- https://github.com/bullets-vim/bullets.vim/activity
- https://github.com/bullets-vim/bullets.nvim
