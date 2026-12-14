# rafamadriz/friendly-snippets

Reviewed 2026-12-13 at [`7a1c9f7`](https://github.com/rafamadriz/friendly-snippets/commit/7a1c9f7897a4eb078b157a04c7af81e5869215b1) on `main`.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash (w1), Kimi K3.1 Pro (w2), Claude Opus 5.5 (w3).

## Verdict

**Clean**: a JSON snippet collection with no Lua that Neovim loads, no loader files or hidden code in history, and 9 small CI/README force-pushes to `main`.

| Check | Result |
| --- | --- |
| Owner and repo | Same owner since 2021-03-27, not a fork, not archived |
| Force-pushes | 9 to `main` (6 in 2023 by rafamadriz, 3 in 2026-09 by co-maintainer sghng), all CI/README diffs |
| History signatures | No loader files, `.vscode/`, worm `.gitignore` entries or navbuddy addresses in any of 855 commits |
| Files outside Lua | Snippet JSONs, `package.json` (no scripts ever), 2 CI validator JS files, `Makefile`, `media/*.gif` |
| Risky calls | 2 `git clone` calls in `debug/*.lua` repro configs, never loaded by Neovim |
| Downloads | None on normal use |

## Findings

No red flags. Points checked by the judge:

### Force-pushes to `main`

- Source: [force-push activity](https://github.com/rafamadriz/friendly-snippets/activity?activity_type=force_push), 12 entries, 9 on `main`.
- `git diff --stat <before> <after>` for each `main` push:
    - 2026-09-11 (sghng, twice, 28 s apart): `9383b65` -> `401e7b6` -> [`41e3902`](https://github.com/rafamadriz/friendly-snippets/commit/41e39025bcb149af24298b59fdfa682584d9cd4b). Workflow `name:` change, then `format.yml` renamed to `checks.yml` with 0 content change.
    - 2026-09-08 (sghng): `1788814` -> [`435e76d`](https://github.com/rafamadriz/friendly-snippets/commit/435e76defdfa76258bcd5fb8c54d67e3d77875f3). Only `.git-blame-ignore-revs` and `format.yml`.
    - 2023-05-01 to 2023-06-04 (rafamadriz, 6 pushes): only `README.md` or `format.yml` (1-6 lines), one with no diff.
- sghng merged [PR #635](https://github.com/rafamadriz/friendly-snippets/pull/635), so has write access (w3, API cache).
- The owner still merges, e.g. [#610](https://github.com/rafamadriz/friendly-snippets/pull/610) at the tip (w3).
- Fact for the diffs. **Inference**, high confidence: routine maintainer amends, not the worm's loader-swapping pattern.

### Old author dates

- 23 commits have author dates over 30 days before their committer dates.
- All touch only snippet JSON or `package.json` snippet entries:
    - 13 liquid commits by Slava M. (authored 2025-12-11, committed 2026-11-05, both `+0300`), from [PR #610](https://github.com/rafamadriz/friendly-snippets/pull/610).
    - 10 docker and django commits from 2022, committed by maintainer Bryant.
- **Inference**, high confidence: rebased contributor PRs.

### Ethereum addresses in `snippets/solidity.json`

- 4 lines in [`snippets/solidity.json`](https://github.com/rafamadriz/friendly-snippets/blob/7a1c9f7897a4eb078b157a04c7af81e5869215b1/snippets/solidity.json) match `0x` plus 40 hex chars.
- They are public Uniswap V2 addresses in snippet text, added in [`bafa37e`](https://github.com/rafamadriz/friendly-snippets/commit/bafa37e6759ff55a551cf704455cecf17732d0c4) (2021, from vscode-solidity).
- Neither navbuddy worm address appears in any commit (`git grep` over all revs: 0 hits).
- Fact.

### Development-only code

- [`debug/validate-snippets.js`](https://github.com/rafamadriz/friendly-snippets/blob/7a1c9f7897a4eb078b157a04c7af81e5869215b1/debug/validate-snippets.js) and [`debug/test-validate-snippets.js`](https://github.com/rafamadriz/friendly-snippets/blob/7a1c9f7897a4eb078b157a04c7af81e5869215b1/debug/test-validate-snippets.js) run only in [`checks.yml`](https://github.com/rafamadriz/friendly-snippets/blob/7a1c9f7897a4eb078b157a04c7af81e5869215b1/.github/workflows/checks.yml).
- Their only process calls are `git ls-files` and `node debug/validate-snippets.js`. No network, no `eval` (w2, w3).
- [`debug/lazy-nvim.lua`](https://github.com/rafamadriz/friendly-snippets/blob/7a1c9f7897a4eb078b157a04c7af81e5869215b1/debug/lazy-nvim.lua) and [`debug/packer-nvim.lua`](https://github.com/rafamadriz/friendly-snippets/blob/7a1c9f7897a4eb078b157a04c7af81e5869215b1/debug/packer-nvim.lua) clone plugin managers, unpinned. They are manual repro configs, not loaded by Neovim.
- The tip has no `plugin/`, `lua/`, `after/` or `ftdetect/` directory.

## Not Checked

- Repo events API returned 22 events (2026-11-13 to 2026-12-13), no `PushEvent`. The activity page was used for force-push coverage.
- Commit signatures: `gpg` not installed.
- sghng's own account activity: not queried, to save API quota.
- Third-party code fetched by the debug configs: out of scope, never run.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-pushes to `main` | 3 (plus "one 2023") | 9 | 9 | 9, per the activity cache. w1 undercounted |
| `git clone` calls in `debug/` | 1 (packer) | 2 | 2 | 2: `lazy-nvim.lua:12` and `packer-nvim.lua:64` |
| Liquid commit zone | `+0300` | `-0400` (sghng's rewrites) | `-0400` (sghng's rewrites) | No conflict: `+0300` is Slava M., `-0400` is sghng |

## Sources

- [Repo](https://github.com/rafamadriz/friendly-snippets) and [reviewed tip](https://github.com/rafamadriz/friendly-snippets/tree/7a1c9f7897a4eb078b157a04c7af81e5869215b1)
- [Force-push activity](https://github.com/rafamadriz/friendly-snippets/activity?activity_type=force_push)
- [Repo events API](https://api.github.com/repos/rafamadriz/friendly-snippets/events) and [owner events API](https://api.github.com/users/rafamadriz/events/public)
- [PR #635](https://github.com/rafamadriz/friendly-snippets/pull/635), [PR #610](https://github.com/rafamadriz/friendly-snippets/pull/610)
- Commits [`41e3902`](https://github.com/rafamadriz/friendly-snippets/commit/41e39025bcb149af24298b59fdfa682584d9cd4b), [`435e76d`](https://github.com/rafamadriz/friendly-snippets/commit/435e76defdfa76258bcd5fb8c54d67e3d77875f3), [`bafa37e`](https://github.com/rafamadriz/friendly-snippets/commit/bafa37e6759ff55a551cf704455cecf17732d0c4)
