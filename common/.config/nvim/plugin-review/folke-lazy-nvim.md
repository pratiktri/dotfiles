# folke/lazy.nvim

Reviewed 2026-12-14 at [`306a055`](https://github.com/folke/lazy.nvim/commit/306a05526ada86a7b30af95c5cc81ffba93fef97) on `main`.
This config clones `--branch=stable` ([lazy.lua](../lua/core/lazy.lua)): tag `stable` is [`85c7ff3`](https://github.com/folke/lazy.nvim/commit/85c7ff3711b730b4030d03144f6db6375044ae82) (v11.17.5), an ancestor of `main`.
Judge: Claude Opus 5.5. Investigators: Claude Opus 5.5 (w1), GLM 5.3 Flash (w2), Qwen3.8 27B (w3).

## Verdict

**Clean**: no red flag in history or code, and every process spawn and download matches a documented plugin-manager feature.

| Check | Result |
| --- | --- |
| Owner and repo | `folke` since 2022-11-20, not a fork, no redirect |
| Force-pushes | 263, all to bot or feature branches, none to `main` |
| History signatures | No loader files, worm entries, Ethereum addresses or hidden-whitespace code |
| Files outside Lua | `scripts/test` (bash), CI YAML, `manifest` data, Docusaurus site on `docs` branch |
| Risky calls | `git`, `build` hooks, `luarocks`/hererocks, URL opener, float terminal, trusted `.lazy.lua` |
| Downloads | Plugin git clones; luarocks rocks from `lumen-oss.github.io` for rockspec plugins |

## Findings

### Force-pushes are release-automation and feature branches

- Judge recount of w1's 9 saved activity pages: 263 `force_push` events.
- Refs: `release-please--branches--main*` (262 incl. components), `create-pull-request/patch` (12), folke feature branches `packspec`, `pkg`, `luarocks`, `nobusy`, `lazy_handler_loading`, `fragment_rework`, `build.lua`.
- Zero events on `refs/heads/main` (judge `grep -c 'refs/heads/main"'` = 0).
- Bot before-SHA [`0f6ea14`](https://github.com/folke/lazy.nvim/commit/0f6ea1450aca9b59c1bffc7826b500b521482668) has a tree identical to merged release [`e6a8824`](https://github.com/folke/lazy.nvim/commit/e6a88243a4a4bb22e820df0b0e3f5a28dc831bf8) (`git diff` empty, judge re-checked in w2's clone).
- Fact for the refs. **Inference** (high confidence) that this is release-please behaviour, not hidden rewrites.

### `stable` to `main` delta is CI-only and generated data

- `git diff --stat stable main`: `.github/workflows/community.yml`, `.github/workflows/docs.yml`, `lua/lazy/community/_generated.lua`.
- Workflow changes are dependabot action bumps only: `actions/checkout@v6`, `actions/cache@v5`, `git-auto-commit-action@v7`.
- `_generated.lua` diff has only name/url/version table entries (judge filter found no other lines).

### Code that runs processes or downloads (documented)

- [`lua/lazy/manage/task/git.lua`](https://github.com/folke/lazy.nvim/blob/main/lua/lazy/manage/task/git.lua): `git` clone/fetch/checkout of user specs.
- [`lua/lazy/manage/task/plugin.lua`](https://github.com/folke/lazy.nvim/blob/main/lua/lazy/manage/task/plugin.lua): runs plugin `build` commands.
- [`lua/lazy/pkg/rockspec.lua`](https://github.com/folke/lazy.nvim/blob/main/lua/lazy/pkg/rockspec.lua): `luarocks install --server https://lumen-oss.github.io/rocks-binaries/`, or hererocks if luarocks is missing.
    - `rocks.enabled` defaults to true, but only plugins shipping a rockspec trigger it.
    - Server switched from `nvim-neorocks.github.io` in signed folke commit [`e31789c`](https://github.com/folke/lazy.nvim/commit/e31789c675e2f591a20fc894b6713398eaa5dddd).
    - No checksum check in lazy.nvim itself. **Inference** (medium): integrity rests on luarocks and the GitHub Pages host.
- [`lua/lazy/core/plugin.lua`](https://github.com/folke/lazy.nvim/blob/main/lua/lazy/core/plugin.lua): `loadstring` of project `.lazy.lua` only after `vim.secure.read` trust prompt.
- [`lua/lazy/util.lua`](https://github.com/folke/lazy.nvim/blob/main/lua/lazy/util.lua): `open`/`xdg-open` for URLs, `termopen` for the float terminal.
- [`lua/lazy/build.lua`](https://github.com/folke/lazy.nvim/blob/main/lua/lazy/build.lua): `wget` of the luarocks manifest, run only by CI.

### Commit metadata

- 188 of 209 folke commits on `main` since 2024-06-01 carry a `gpgsig` header (judge re-count).
- The 21 unsigned share one committer time, 2024-06-24, the v11 `pkg` rebase (w1).
- 3 dependabot merges by collaborator Christian Clason, author date weeks before commit date (w1, w3). **Inference** (high): normal late merges.
- [`package.json`](https://github.com/folke/lazy.nvim/blob/docs/package.json) exists only on the `docs` branch ([`df4dc74`](https://github.com/folke/lazy.nvim/commit/df4dc74), "feat: initial site"): standard Docusaurus scripts, no local file run.

## Not Checked

- GPG signature validity: `gpg` isn't installed, only `gpgsig` presence was counted.
- Contents of rocks on `lumen-oss.github.io`: not fetched.
- Reusable workflows from `folke/github@main`: run in CI, not on user machines.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-push count | 263 over 9 pages | ~60 over 2 pages | Pages unreadable | 263, w1 right; w2 paged less |
| Commits signed | 188/209 recent folke commits have `gpgsig` | "No commits are signed" (`%G?` = N) | Not checked | w1 right: `%G?` reports N without `gpg` |
| Rocks server risk | Noted, by design | Says rockspecs from luarocks.org | Third-party mirror, medium | `lumen-oss.github.io`, documented, low risk |

## Sources

- Repo: https://github.com/folke/lazy.nvim
- Force-pushes: https://github.com/folke/lazy.nvim/activity?activity_type=force_push
- Commits: [`306a055`](https://github.com/folke/lazy.nvim/commit/306a05526ada86a7b30af95c5cc81ffba93fef97), [`85c7ff3`](https://github.com/folke/lazy.nvim/commit/85c7ff3711b730b4030d03144f6db6375044ae82), [`e31789c`](https://github.com/folke/lazy.nvim/commit/e31789c675e2f591a20fc894b6713398eaa5dddd), [`0f6ea14`](https://github.com/folke/lazy.nvim/commit/0f6ea1450aca9b59c1bffc7826b500b521482668), [`e6a8824`](https://github.com/folke/lazy.nvim/commit/e6a88243a4a4bb22e820df0b0e3f5a28dc831bf8)
- Owner repos: https://github.com/folke?tab=repositories
- Bare clones: `/tmp/plugin-review/folke-lazy-nvim/w1/lazy.nvim.git`, `/tmp/plugin-review/folke-lazy-nvim/w2/lazy.nvim.git`
