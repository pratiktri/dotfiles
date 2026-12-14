# MeanderingProgrammer/render-markdown.nvim

Reviewed 2026-12-13 at [`d0eec75`](https://github.com/MeanderingProgrammer/render-markdown.nvim/commit/d0eec75532054052517b493f70d9e804fb40a35c) on `main`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), Kimi K3.1 Pro (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: no loader files, hidden code or network calls, and the 4 force-pushes from 2024 only amended co-author trailers.

| Check | Result |
| --- | --- |
| Owner and repo | Same owner since 2024-03, not a fork, no redirect |
| Force-pushes | 4, all in 2024, before/after trees identical |
| History signatures | No loader files or hidden code in any of 749 commits |
| Files outside Lua | 3 Python dev scripts, 1 CI workflow, `justfile` |
| Risky calls | `vim.system` / `vim.fn.system` for the documented LaTeX converter |
| Downloads | None in plugin code |

## Findings

No red flags. Notes behind the verdict:

### Force-pushes only fixed co-author trailers

- The [force-push activity page](https://github.com/MeanderingProgrammer/render-markdown.nvim/activity?activity_type=force_push) lists 4 pushes to `main` by the owner (w2, w3):

| Pushed (UTC) | Before | After |
| --- | --- | --- |
| 2024-03-25 | [`8787fdf`](https://github.com/MeanderingProgrammer/render-markdown.nvim/commit/8787fdf63ca4ea0f4a38a78774b3aca51c8e1856) | [`38f7cbc`](https://github.com/MeanderingProgrammer/render-markdown.nvim/commit/38f7cbcc0024737901ba87ee8bf1a6d466f99774) |
| 2024-04-11 | [`cb352b7`](https://github.com/MeanderingProgrammer/render-markdown.nvim/commit/cb352b750938db701f57db48a127a14a2c75c2dd) | [`af819f3`](https://github.com/MeanderingProgrammer/render-markdown.nvim/commit/af819f39c63aeb09ff3801dbfd5188cea55e48e7) |
| 2024-08-21 | [`62da5dd`](https://github.com/MeanderingProgrammer/render-markdown.nvim/commit/62da5dd31d1ae0949ca8a7633a1695cab336b2d9) | [`87c620c`](https://github.com/MeanderingProgrammer/render-markdown.nvim/commit/87c620c1872ae32d7c53f924a7f325c1a15107b1) |
| 2024-08-21 | [`87c620c`](https://github.com/MeanderingProgrammer/render-markdown.nvim/commit/87c620c1872ae32d7c53f924a7f325c1a15107b1) | [`739d845`](https://github.com/MeanderingProgrammer/render-markdown.nvim/commit/739d8458d6c5742fbcf96a5961b88670fefa1d53) |

- Judge check: `git rev-parse <sha>^{tree} <sha>^` gives the same tree and parent for each before/after pair, e.g. tree `263041f` and parent `106946a` for both `8787fdf` and `38f7cbc`.
- Fact: none of the rewrites changed a file.

### Tag v5.0.1 is off `main`

- [`v5.0.1`](https://github.com/MeanderingProgrammer/render-markdown.nvim/tree/v5.0.1) points at [`24fb43f`](https://github.com/MeanderingProgrammer/render-markdown.nvim/commit/24fb43f6b0504061c23aba39af0ebe6f82faa334), authored by the owner on 2024-08-11 (w1).
- Judge check: its parent is on `main`, and `git diff --stat v5.0.1^ v5.0.1` shows 3 files.
    - `plugin/render-markdown.lua`: a `vim.notify` about the LuaRocks rename from `markdown.nvim`.
    - `.github/workflows/luarocks.yml`: `name: markdown.nvim`.
    - `.gitignore`: `/temp/`.
- **Inference** (high confidence): a release for the old LuaRocks name. lazy.nvim tracks `main`, so this config doesn't use it.

### LaTeX converter calls

- [`handler/latex.lua` L109-L125](https://github.com/MeanderingProgrammer/render-markdown.nvim/blob/d0eec75532054052517b493f70d9e804fb40a35c/lua/render-markdown/handler/latex.lua#L109-L125) passes `$...$` formulas on stdin to the configured converter.
- Defaults are `utftex` and `latex2text`, documented in the [README](https://github.com/MeanderingProgrammer/render-markdown.nvim/blob/d0eec75532054052517b493f70d9e804fb40a35c/README.md#L63-L67).
- Only binaries found with `vim.fn.executable` run ([`lib/env.lua` L77](https://github.com/MeanderingProgrammer/render-markdown.nvim/blob/d0eec75532054052517b493f70d9e804fb40a35c/lua/render-markdown/lib/env.lua#L77)).
- Judge check: `git grep` at HEAD finds no `loadstring`, `dofile`, `os.execute`, `io.popen`, `jobstart`, `curl` or `wget` in Lua.

### Files outside Lua

- [`scripts/update.py`](https://github.com/MeanderingProgrammer/render-markdown.nvim/blob/main/scripts/update.py): doc updater.
- [`scripts/generate.py`](https://github.com/MeanderingProgrammer/render-markdown.nvim/blob/main/scripts/generate.py): benchmark file generator.
- [`demo/run.py`](https://github.com/MeanderingProgrammer/render-markdown.nvim/blob/main/demo/run.py): records demo GIFs with `vhs`.
- All 3 run only from the [`justfile`](https://github.com/MeanderingProgrammer/render-markdown.nvim/blob/main/justfile), never from plugin code.
- [`demo/minit.lua`](https://github.com/MeanderingProgrammer/render-markdown.nvim/blob/main/demo/minit.lua) fetches 4 GitHub plugins with `vim.pack.add`, demo only.
- [`luarocks.yml`](https://github.com/MeanderingProgrammer/render-markdown.nvim/blob/main/.github/workflows/luarocks.yml) uses the unpinned `rlalik/setup-cpp-compiler@master`, on tag pushes only. It doesn't reach a git install.

### Owner's other repos

- 5 repos were updated 2026-10-10 within minutes, each with one owner commit `chore: format justfile`, e.g. [stashpad.nvim `6f2c26e`](https://github.com/MeanderingProgrammer/stashpad.nvim/commit/6f2c26ee72365a464ab59751507112c8b7d312c0) (w1, w2, w3).
- **Inference** (high confidence): a routine bulk tidy-up.

## Not Checked

- Push history older than the ~30 pushes on the [activity page](https://github.com/MeanderingProgrammer/render-markdown.nvim/activity), apart from the force-push filter.
- Commit signatures: the owner doesn't sign commits, so there is nothing to compare.
- LuaRocks package contents, not used by this config.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-pushes | Activity page not reachable | 4, trees identical | 4, trees identical | 4, trees identical (judge checked trees and parents) |
| Files outside Lua | "4 Python files", lists 3 | 3 Python scripts | 3 Python scripts | 3 (`git ls-tree` at HEAD) |
| Tag v5.0.1 off `main` | Benign rename notice | Not mentioned | Not mentioned | Benign (judge checked the diff) |

## Sources

- [Repo](https://github.com/MeanderingProgrammer/render-markdown.nvim) and HEAD [`d0eec75`](https://github.com/MeanderingProgrammer/render-markdown.nvim/commit/d0eec75532054052517b493f70d9e804fb40a35c)
- [Force-push activity](https://github.com/MeanderingProgrammer/render-markdown.nvim/activity?activity_type=force_push) and [activity](https://github.com/MeanderingProgrammer/render-markdown.nvim/activity)
- [Owner repositories](https://github.com/MeanderingProgrammer?tab=repositories)
- Tag [`v5.0.1`](https://github.com/MeanderingProgrammer/render-markdown.nvim/tree/v5.0.1)
- Bare clone used by the judge: `w3/rm.git`
