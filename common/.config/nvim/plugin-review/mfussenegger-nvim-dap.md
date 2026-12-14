# mfussenegger/nvim-dap

Reviewed 2026-12-14 at [`844fb68`](https://github.com/mfussenegger/nvim-dap/commit/844fb68fb8716fb85e68e133668f4f195ac7aa5f) on `master`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), Kimi K3.1 Pro (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: same owner since 2020, the 4 force-pushes to `master` are small owner amends, history has no loader files or hidden code, and every process or network call is a documented debugger feature.

| Check | Result |
| --- | --- |
| Owner and repo | `mfussenegger` since the first commit (2020-04-15). Not a fork, no redirect |
| Force-pushes | 90, all by `mfussenegger`. 4 on `master`, all small amends |
| History signatures | No loader files, whitespace-hidden code or `folderOpen` in any commit |
| Files outside Lua | 2 Python test fixtures, CI yaml, rockspec, issue templates |
| Risky calls | Adapter spawn, DAP TCP, `runInTerminal`, `ps`/`tasklist`/`find`. All documented |
| Downloads | None from plugin code |

## Findings

No red flags. The notes below were checked because they look like red-flag patterns.

### Force-pushes to `master`

The [force-push activity page](https://github.com/mfussenegger/nvim-dap/activity?activity_type=force_push) lists 90 events from 2023-03-15 to 2026-03-26, all pushed by `mfussenegger` (w2, judge check of w2's event list). 4 are on `master`:

| Pushed (UTC) | Before -> after | Change (judge `git diff --stat`) |
| --- | --- | --- |
| 2026-03-26 | `718d092` -> [`2a8799a`](https://github.com/mfussenegger/nvim-dap/commit/2a8799ad91a1495c6bdf753f9b2179b3ff0f5bba) | Removed 7 test lines in `spec/repl_spec.lua` |
| 2026-01-28 | `cf8673c` -> [`b9639ca`](https://github.com/mfussenegger/nvim-dap/commit/b9639ca05dd692647594733554640377ec6b1ab9) | Reordered: dropped commit re-applied as [`e47878d`](https://github.com/mfussenegger/nvim-dap/commit/e47878dcf1ccc30136b30d19ab19fe76946d61cd) |
| 2024-07-17 | `0a54fc9` -> [`bc03b83`](https://github.com/mfussenegger/nvim-dap/commit/bc03b83c94d0375145ff5ac6a6dcf28c1241e06f) | 1-line amend in `lua/dap/entity.lua` |
| 2024-05-16 | `484a30a` -> [`5a2f712`](https://github.com/mfussenegger/nvim-dap/commit/5a2f7121869394502521c52b2bc581ab22c69447) | 2-line amend in `lua/dap.lua` and `lua/dap/entity.lua` |

- `cf8673c` (Mia Nowill, 3 lines in `lua/dap.lua`) and `e47878d` have the same `git patch-id` (judge check).
- `b9639ca` is an ancestor of `master`. `cf8673c` is not (judge check).
- **Inference** (high confidence): ordinary amends and rebases by the owner, not repeated loader swaps.

### Tip stacked on an older owner commit

- [`74445dd`](https://github.com/mfussenegger/nvim-dap/commit/74445dd83b45d8bc1dec5692f14c7be007141ca6) was authored 2026-09-02 `+0200` and committed 2026-12-10 `+0100` by Mathias Fussenegger (judge check).
- It touches only `spec/run_server.lua` and `spec/server_executable_spec.lua` (w3).
- The zone shift is CEST to CET, not a foreign zone.
- **Inference** (high confidence): a local WIP commit rebased before a normal push.

### README points to Codeberg

- [`f80de8a`](https://github.com/mfussenegger/nvim-dap/commit/f80de8ad944b1c464941cfcede597ab859060359) (2025-05-21) switched README and rockspec links to `codeberg.org/mfussenegger/nvim-dap` (w3).
- Same owner name. GitHub `master` still gets owner pushes.
- **Inference** (high confidence): a move by the same owner, not a handover.

### Process and network calls

- [`lua/dap/session.lua`](https://github.com/mfussenegger/nvim-dap/blob/844fb68fb8716fb85e68e133668f4f195ac7aa5f/lua/dap/session.lua) spawns user-configured adapters, connects to them over TCP and runs `runInTerminal` requests.
- [`lua/dap/utils.lua`](https://github.com/mfussenegger/nvim-dap/blob/844fb68fb8716fb85e68e133668f4f195ac7aa5f/lua/dap/utils.lua) runs `ps`/`tasklist` for `pick_process` and `find` for `pick_file`.
- [`lua/dap/ext/vscode.lua`](https://github.com/mfussenegger/nvim-dap/blob/844fb68fb8716fb85e68e133668f4f195ac7aa5f/lua/dap/ext/vscode.lua) reads `.vscode/launch.json`. Its commands run only when the user starts a debug session.
- The `$schema` URL in [`lua/dap/_cmds.lua`](https://github.com/mfussenegger/nvim-dap/blob/844fb68fb8716fb85e68e133668f4f195ac7aa5f/lua/dap/_cmds.lua) is template text, not fetched.
- [`spec/debugpy_spec.lua`](https://github.com/mfussenegger/nvim-dap/blob/844fb68fb8716fb85e68e133668f4f195ac7aa5f/spec/debugpy_spec.lua) runs `pip install debugpy` only in tests.
- [`spec/bad_adapter.py`](https://github.com/mfussenegger/nvim-dap/blob/844fb68fb8716fb85e68e133668f4f195ac7aa5f/spec/bad_adapter.py) exits with status 10. [`spec/example.py`](https://github.com/mfussenegger/nvim-dap/blob/844fb68fb8716fb85e68e133668f4f195ac7aa5f/spec/example.py) prints test values.

## Not Checked

- Force-pushes before 2023-03-15: the activity page ended there (w3).
- Commit signatures: all commits are unsigned, and `gpg` isn't installed.
- Codeberg content: w1 reports its tip matches `844fb68`. The judge didn't recheck this.
- The adapters and runtime behaviour were not run, per the safety rules.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-pushes | 30 events, 2 on `master` | 90 events, 4 on `master` | 4 on `master` | 90 and 4. w1 read only the first page |
| Root commit SHA | `e06bbc686ed9...` | `e06bbc6effbf...` | Not given | `e06bbc6effbfa8e962fadce0ec6f2ec19b86ba96`. w1's full SHA is wrong |
| `e47878d` SHA | `e47878d7865f...` | `e47878dcf1cc...` | `e47878dcf1cc` | `e47878dcf1ccc30136b30d19ab19fe76946d61cd`. w1's full SHA is wrong |
| Commit count | 754 on `master`, 764 in all refs | 920 | 754 | 754 on `master`, 764 in all refs. w2 counted fetched before-SHAs too |
| Codeberg link | Same owner | Not raised | Same owner | Same owner |

## Sources

- Repo: https://github.com/mfussenegger/nvim-dap
- Force-pushes: https://github.com/mfussenegger/nvim-dap/activity?activity_type=force_push
- Activity: https://github.com/mfussenegger/nvim-dap/activity
- Owner repos: https://github.com/mfussenegger?tab=repositories
- Root commit: https://github.com/mfussenegger/nvim-dap/commit/e06bbc6effbfa8e962fadce0ec6f2ec19b86ba96
- Tip: https://github.com/mfussenegger/nvim-dap/commit/844fb68fb8716fb85e68e133668f4f195ac7aa5f
- Codeberg: https://codeberg.org/mfussenegger/nvim-dap
