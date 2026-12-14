# HakonHarnes/img-clip.nvim

Reviewed 2026-12-13 at [`99848da`](https://github.com/HakonHarnes/img-clip.nvim/commit/99848daf801789dbebe2192b475eb887d375002c) on `main`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), DeepSeek V4.1 Flash (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: no sign of compromise in any commit, but two owner-written bugs can run untrusted input (see Findings).

| Check | Result |
| --- | --- |
| Owner and repo | Same owner since 2023-12-04, not a fork |
| Force-pushes | On `main` only 2023-12-04..2023-12-11, then feature branches only, last 2025-05-18 |
| History signatures | No loader files, hidden code, `_0x` names or Ethereum addresses in any of 478 commits |
| Files outside Lua | CI, `Makefile`, lint config, docs, GIFs, `tests/run` |
| Risky calls | One `vim.fn.system` wrapper: clipboard tools, `curl`, `cp`, `process_cmd`. Plus `dofile` of `.img-clip.lua` |
| Downloads | No build hook or binaries. `curl` fetches only image URLs the user pastes |

## Findings

### 1. Shell injection through a pasted URL or path

- [`util.lua#L133`](https://github.com/HakonHarnes/img-clip.nvim/blob/99848daf801789dbebe2192b475eb887d375002c/lua/img-clip/util.lua#L133) builds `curl -s -I ... '%s'` from the raw string.
- [`paste.lua#L74`](https://github.com/HakonHarnes/img-clip.nvim/blob/99848daf801789dbebe2192b475eb887d375002c/lua/img-clip/paste.lua#L74) builds `curl -o '%s' '%s'` the same way.
- [`util.execute`](https://github.com/HakonHarnes/img-clip.nvim/blob/99848daf801789dbebe2192b475eb887d375002c/lua/img-clip/util.lua#L37) runs it with `sh -c` on Linux and macOS.
- [`sanitize_input`](https://github.com/HakonHarnes/img-clip.nvim/blob/99848daf801789dbebe2192b475eb887d375002c/lua/img-clip/util.lua#L96) strips only outer quotes and control characters, so an inner `'` ends the quoting.
- Fact: the missing escaping, checked in the code by the judge.
- w3 reports a local `printf` test where a crafted URL ran a command (not re-run by the judge).
- Added by the owner in [`7853b70`](https://github.com/HakonHarnes/img-clip.nvim/commit/7853b70012c52440b268032be039f03b21291609) (per w3).
- This config sets `drag_and_drop = { enabled = false }` in `lua/plugins/lang-markdown.lua`, so only `:PasteImage` with crafted clipboard text reaches it.
- **Inference** (high): a bug, not malice. Needs the user to copy crafted text and then run `:PasteImage`.

### 2. `.img-clip.lua` is run with `dofile` on terminal paste

- [`plugin/img-clip.lua#L47`](https://github.com/HakonHarnes/img-clip.nvim/blob/99848daf801789dbebe2192b475eb887d375002c/plugin/img-clip.lua#L47) wraps `vim.paste` and calls `config.get_opt("drag_and_drop.enabled")` on every paste.
- [`get_opt`](https://github.com/HakonHarnes/img-clip.nvim/blob/99848daf801789dbebe2192b475eb887d375002c/lua/img-clip/config.lua#L305-L314) falls through to `get_config()`.
- [`get_config`](https://github.com/HakonHarnes/img-clip.nvim/blob/99848daf801789dbebe2192b475eb887d375002c/lua/img-clip/config.lua#L168-L170) finds `.img-clip.lua` upward and runs `pcall(dofile, ...)`, with no `vim.secure.read` trust prompt.
- This happens before `enabled = false` is read, so this config doesn't prevent it.
- Documented in the README ("Project-specific settings with the `.img-clip.lua` file").
- **Inference** (high): a bracketed terminal paste inside an untrusted repo that ships `.img-clip.lua` runs that repo's Lua.

## Not Checked

- Content of commits dropped by the 2023-12 force-pushes: no longer in the clone. The last `main` head of that series, `76d0f94`, is an ancestor of `main`.
- Branch `feat/embed.nvim`, force-pushed on 2025-03-31: intermediate commits are gone. Never merged.
- Repo and owner events, and the issue search: the investigators used the GitHub API, which the current rules forbid. The judge didn't re-check them.
- Commit signatures: `gpg` isn't installed.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-pushes | Page not parsed, not checked | 51 on `main` in the first week, 23 on branches | `main` only in the first week, then branches | w2/w3: w3's saved activity pages show `main` force-pushes 2023-12-04..2023-12-11, last on any branch 2025-05-18 |
| URL quoting | Not raised | Informational | Shell injection | Confirmed in code, a bug, not a compromise |
| `.img-clip.lua` on paste | Documented feature | Runs on first image paste | Runs on every terminal paste | w3: `vim.paste` calls `get_opt`, which loads the file |
| Files outside Lua | "None" | Listed | Listed | w2/w3: `git log --all --name-only` shows CI, `Makefile`, docs, GIFs, `tests/run` |

## Sources

- [Repository](https://github.com/HakonHarnes/img-clip.nvim)
- [Tip commit `99848da`](https://github.com/HakonHarnes/img-clip.nvim/commit/99848daf801789dbebe2192b475eb887d375002c)
- [Commit `7853b70`](https://github.com/HakonHarnes/img-clip.nvim/commit/7853b70012c52440b268032be039f03b21291609), [commit `76d0f94`](https://github.com/HakonHarnes/img-clip.nvim/commit/76d0f943b2800bc2648ac79b6a78febc55f95eae)
- [Force-push activity](https://github.com/HakonHarnes/img-clip.nvim/activity?activity_type=force_push), 2 pages saved by w3
- Bare clone: `/tmp/plugin-review/hakonharnes-img-clip-nvim/w3/repo.git`
