# mikesmithgh/kitty-scrollback.nvim

Reviewed 2026-12-14 at [`4994c85`](https://github.com/mikesmithgh/kitty-scrollback.nvim/commit/4994c85e0f291598d0748488653c83cb698fd281) on `main` (tag `v9.3.1`).
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), DeepSeek V4.1 Flash (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: the original owner's repo, with no loader files, hidden code or worm-style history rewrites, and every process call is a documented `kitty`, `sed` or `git` call.

| Check | Result |
| --- | --- |
| Owner and repo | Same owner since 2023-03-08, not a fork, not archived |
| Force-pushes | 9 to `main`, all 2023-08-21 to 2024-03-10, all by `mikesmithgh`, only docs and early code |
| History signatures | No loader files, `folderOpen`, `_0x` names or Ethereum addresses in any of the 456 commits |
| Files outside Lua | 3 kitten `.py` files (plus dev-only `kitty_debug_config.py` at `v4.3.6`), dev/CI shell scripts, workflows |
| Risky calls | `vim.system`/`jobstart`/`termopen` for `kitty @ ...`, `sed`, `git describe` |
| Downloads | None at runtime. Only CI and dev scripts download kitty and tools |

## Findings

No red-flag findings. Context notes:

### Force-pushes to `main` are old and benign

- The [force-push activity page](https://github.com/mikesmithgh/kitty-scrollback.nvim/activity?activity_type=force_push) has 9 force-pushes to `main` over 3 pages. The rest are to feature branches.
    - Judge check: the saved activity pages (w3) hold 9 `refs/heads/main` entries. Every pusher on page 1 is `mikesmithgh`.
- Latest to `main`: 2024-03-10, [`4f30111`](https://github.com/mikesmithgh/kitty-scrollback.nvim/commit/4f30111d292eed3a2f3ee5564844bf26ca59dfe9) -> [`db6b2cc`](https://github.com/mikesmithgh/kitty-scrollback.nvim/commit/db6b2cc074bb9350c048b899198907f88720bd39).
    - Both have tree `61821ab`, so the content is identical. Only the committer changed, from `GitHub` to `Mike Smith`.
    - Author `Guten` (+0800) is an outside PR contributor, which explains the zone mismatch.
- The other 8 (2023-08-21 to 2023-09-15) changed only:
    - `README.md` and vimdoc.
    - Panvimdoc workflow and doc-build scripts (`doit.sh` and `panvimdoc.sh` were removed).
    - `launch.lua`, `init.lua`, `restore_opts.lua`, `kitty_commands.lua`.
    - [`python/kitty_scrollback_nvim.py`](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/main/python/kitty_scrollback_nvim.py).
- All 9 "after" commits are ancestors of `main`.
- Fact (judge: `git diff --name-only <before> <after>` for each of the 9 pushes).

### Commit metadata

- A few commits have author and committer zones that differ, e.g. [`8b45113`](https://github.com/mikesmithgh/kitty-scrollback.nvim/commit/8b45113235dc6ef2f998c009f6b552621ed2301b) and [`cf618dc`](https://github.com/mikesmithgh/kitty-scrollback.nvim/commit/cf618dc33d2d4cd504b03e52b95b3472e96d9543). These are PR rebases and squash merges.
- Committer zones are only `-0400`, `-0500` and `+0000` (bots). None uses the worm's `-0700`/`-0800`.
- **Inference**, high confidence: normal GitHub workflow.

### Version actually used by this config

- `lua/plugins/utility-plugs.lua` pins `version = "^4.0.0"`, so lazy.nvim uses [`v4.3.6`](https://github.com/mikesmithgh/kitty-scrollback.nvim/releases/tag/v4.3.6) (`3b0eba2`, 2024-06-01), not the tip.
- Judge check: at `v4.3.6` and `main`, `lua/` and `python/` have no `curl`, `wget`, `urllib`, `requests`, `loadstring`, `io.popen`, `os.execute` or `base64`. The only `socket` hits are kitty remote-control help text and tmux socket paths.
- Fact. That the pin is older than intended is an **Inference** (medium confidence), not a security issue.

### Downloads in dev/CI only

- [`scripts/internal/__kitty_installer.sh`](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/main/scripts/internal/__kitty_installer.sh) fetches kitty from `github.com/kovidgoyal/kitty`.
- [`scripts/mini.sh`](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/main/scripts/mini.sh) clones the plugin.
- [`.github/workflows/tests.yml`](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/main/.github/workflows/tests.yml) installs ngrok and TurboVNC.
- lazy.nvim runs none of these. The spec has no `build` key.
- Fact.

## Not Checked

- Owner's cross-repo push activity. The investigators' data came from the GitHub API, which these rules no longer allow.
- Commit signatures: `gpg` isn't installed.
- Whether a tag was ever moved. A clone can't show this.
- The installed commit under lazy.nvim's directory. It wasn't found.
- Runtime behaviour. Nothing from the clone was run.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-pushes to `main` | 1 (2024-03-10) | Not checked (page client-rendered) | 9 (2023-08-21 to 2024-03-10) | w3: 9 `main` entries across the 3 saved activity pages. w1 saw only the first 30 entries |
| Python kitten files | 3 | 3 | 3 (+1 dev-only at `v4.3.6`) | Agree |
| Verdict | Clean | Clean | Clean | Clean |

## Sources

- Repo: https://github.com/mikesmithgh/kitty-scrollback.nvim
- Tip: https://github.com/mikesmithgh/kitty-scrollback.nvim/commit/4994c85e0f291598d0748488653c83cb698fd281
- Force-pushes: https://github.com/mikesmithgh/kitty-scrollback.nvim/activity?activity_type=force_push
- Installed tag: https://github.com/mikesmithgh/kitty-scrollback.nvim/releases/tag/v4.3.6
- Rewrite: https://github.com/mikesmithgh/kitty-scrollback.nvim/commit/db6b2cc074bb9350c048b899198907f88720bd39
- Bare clone: `/tmp/plugin-review/mikesmithgh-kitty-scrollback-nvim/w3/ksb.git`
