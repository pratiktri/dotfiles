# nvim-tree/nvim-web-devicons

Reviewed 2026-12-13 at [`ff24e6b`](https://github.com/nvim-tree/nvim-web-devicons/commit/ff24e6b2dca4468aceb55418aa6938273dadb8eb) on `master`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), Kimi K3.1 Pro (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: icon data tables and highlight code only, with no process or network calls at runtime, no force-push to `master` and no worm signatures in history.

| Check | Result |
| --- | --- |
| Owner and repo | `nvim-tree` org, not a fork, created 2020-05-29 by `kiyan42` |
| Force-pushes | None to `master` in events or the full activity log |
| History signatures | No loader files, hidden whitespace code or `folderOpen` in any commit |
| Files outside Lua | `Makefile`, `Dockerfile`, `scripts/filetypes.sh`, CI YAML: dev tooling |
| Risky calls | None in runtime Lua or Vimscript |
| Downloads | None at runtime. Dev-only `Makefile` and `Dockerfile` fetch from GitHub and registries |

## Findings

### Dev-only downloads without checksums

- [`Makefile`](https://github.com/nvim-tree/nvim-web-devicons/blob/ff24e6b2dca4468aceb55418aa6938273dadb8eb/Makefile) lines 26 and 30 `curl` GitHub tag tarballs of [`vim-colortemplate`](https://github.com/lifepillar/vim-colortemplate) and [`mini.align`](https://github.com/echasnovski/mini.align) without a checksum.
- The tags are pinned to `v2.2.3` and `v0.14.0`.
- [`Dockerfile`](https://github.com/nvim-tree/nvim-web-devicons/blob/ff24e6b2dca4468aceb55418aa6938273dadb8eb/Dockerfile) installs Neovim `stable`, `luacheck` (luarocks) and `@johnnymorganz/stylua-bin` (npm), none pinned.
- Neither file runs on plugin load, and lazy.nvim needs no `build` hook.
- Fact: this is contributor supply-chain exposure only. It isn't a risk to users of the plugin.

## Not Checked

- GPG signatures on the GitHub web-flow merge commits: `gpg` isn't installed in the sandbox.
- Pushes to `master` older than the events window (2026-07-14). Only the force-push activity page covers them, and it has no `master` entry.
- Third-party GitHub Actions in CI. They don't run on the user's machine.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Events window | 100 events, back to 2026-11-13 | 2026-11-13 to 2026-12-12 | 90 days | Cached events: 57 events, 2026-07-14 to 2026-12-12. w1 and w2 misread the window. Doesn't change the verdict. |
| `Dockerfile` downloads | Listed as a dev file | Unpinned dev downloads | Neovim stable plus tools | Judge confirmed `stable`, `luarocks` and `npm` installs, all dev-only |

## Sources

- Repo: https://github.com/nvim-tree/nvim-web-devicons
- Repo API: https://api.github.com/repos/nvim-tree/nvim-web-devicons
- Events: https://api.github.com/repos/nvim-tree/nvim-web-devicons/events?per_page=100
- Org events: https://api.github.com/orgs/nvim-tree/events?per_page=100
- Force-push activity: https://github.com/nvim-tree/nvim-web-devicons/activity?activity_type=force_push
- Pushes to `master` in the window, each a fast-forward (`merge-base --is-ancestor`):
    - [`0dc0cfb...55ded66`](https://github.com/nvim-tree/nvim-web-devicons/compare/0dc0cfb0c6858041174a53c7aa4adaf65e994b3c...55ded669f2adc8bbf486a2f1a4c27e25d67f0e5e)
    - [`38a6646...305bd32`](https://github.com/nvim-tree/nvim-web-devicons/compare/38a664602667d0aa8c00de4c643805fa26808452...305bd328699944a9a89c3b41bf241511c626fa81)
    - [`305bd32...ff24e6b`](https://github.com/nvim-tree/nvim-web-devicons/compare/305bd328699944a9a89c3b41bf241511c626fa81...ff24e6b2dca4468aceb55418aa6938273dadb8eb)
