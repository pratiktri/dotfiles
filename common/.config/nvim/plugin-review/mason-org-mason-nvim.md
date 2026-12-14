# mason-org/mason.nvim

Reviewed 2026-12-14 at [`2a6940af`](https://github.com/mason-org/mason.nvim/commit/2a6940af80375532e5e9e7c1f2fc6319a1b7a69d) on `main`.
Judge: Claude Opus 5.5. Investigators: Claude Opus 5.5 (w1), GLM 5.3 Flash (w2), Qwen3.8 27B (w3).

## Verdict

**Clean**: no worm signatures in any commit, no force-push to `main`, and every network and process call serves the documented installer.

| Check | Result |
| --- | --- |
| Owner and repo | Moved from `williamboman` to `mason-org` in May 2025, same maintainer, not a fork |
| Force-pushes | None on `main`. 30 on feature and release-please branches only |
| History signatures | No loader files, hidden whitespace code or `folderOpen` in any commit |
| Files outside Lua | No JS, Python, Gradle or `package.json`. Only a test `Makefile`, CI YAML, docs |
| Risky calls | `curl`/`wget` fetch, `uv.spawn` for package managers, sandboxed `loadstring` |
| Downloads | Tools from GitHub releases, npm, PyPI, cargo, Open VSX. No checksum check |

## Findings

### Repo moved from williamboman to mason-org

- `https://github.com/williamboman/mason.nvim` returns a 301 to `mason-org/mason.nvim` (w1, w3).
- [`7c7318e8`](https://github.com/mason-org/mason.nvim/commit/7c7318e8bae7e3536ef6b9e86b9e38e74f2e125e) "docs: update references to mason-org/mason.nvim (#1925)", 2025-05-06, by William Boman.
- `william@redwill.se` authored 1248 commits across all branches, from the first commit on. Next is `williambotman[bot]` with 227.
- Fact: the move is to the maintainer's own org, not a handover to another person.

### Rebased v2 commits on main (benign)

- About 40 `main` commits have 2023-2025 author dates and committer date 2025-02-19 `+0100`.
- Example: [`11bf22e1`](https://github.com/mason-org/mason.nvim/commit/11bf22e12bea0b4f3d54105492fd4fa764b897e6), authored 2024-02-08, committed 2025-02-19 12:15.
- Author and committer are both William Boman, in his usual `+0100`/`+0200` zones.
- The all-commit signature scans find nothing in that range.
- **Inference**, high confidence: a long-lived v2 branch was rebased before the v2.0.0 release, not a worm rewrite.

### Downloads are not checksum-verified (design)

- [`lua/mason-registry/sources/github.lua`](https://github.com/mason-org/mason.nvim/blob/2a6940af80375532e5e9e7c1f2fc6319a1b7a69d/lua/mason-registry/sources/github.lua) fetches `registry.json.zip` and `checksums.txt` from [mason-org/mason-registry](https://github.com/mason-org/mason-registry) releases, but never compares them.
- Package downloads in [`fetch.lua`](https://github.com/mason-org/mason.nvim/blob/2a6940af80375532e5e9e7c1f2fc6319a1b7a69d/lua/mason-core/fetch.lua) and [`installer/managers/common.lua`](https://github.com/mason-org/mason.nvim/blob/2a6940af80375532e5e9e7c1f2fc6319a1b7a69d/lua/mason-core/installer/managers/common.lua) verify no hash.
- Why it matters: trust rests on the `mason-org` account, the registry and upstream release hosts.
- Fact, from code at the tip. Upstream's trust model, not tampering.

### `loadstring` on registry templates

- [`expr.lua:63`](https://github.com/mason-org/mason.nvim/blob/2a6940af80375532e5e9e7c1f2fc6319a1b7a69d/lua/mason-core/installer/compiler/expr.lua#L63): `setfenv(assert(loadstring("return " .. expr), ...), ctx)()`.
- It evaluates `{{ }}` templates from registry package specs, in an env with only filters and version data.
- Fact: same trust boundary as the registry.

### Socket Firewall client, off by default

- [`24e77d52`](https://github.com/mason-org/mason.nvim/commit/24e77d5289db0f7b6f4b405683047315b66dc75b) "feat: add support for socket.dev firewall client ([#2088](https://github.com/mason-org/mason.nvim/pull/2088))", 2026-05-22.
- `firewall.enabled = false` in [`settings.lua`](https://github.com/mason-org/mason.nvim/blob/2a6940af80375532e5e9e7c1f2fc6319a1b7a69d/lua/mason/settings.lua). This config doesn't enable it.

## Not Checked

- Force-pushes older than the 30 events on the activity page (2026-05-14 to 2026-06-11). The page doesn't paginate server-side.
- Commit signatures: `gpg` isn't installed.
- Contents of [mason-org/mason-registry](https://github.com/mason-org/mason-registry) and the binaries it points to.
- Org-wide push bursts: the org repositories page lists no per-repo timestamps (w3). w1 saw updates spread from 2024-06 to 2026-12.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Transfer date | May 2025 | 2023 | Not dated | May 2025: `7c7318e8` dated 2025-05-06 |
| Force-pushes | None on `main` | Not verifiable | None on `main` | None on `main`: saved activity pages list 30 force-pushes, none to `main` |

## Sources

- Repo: https://github.com/mason-org/mason.nvim
- Old location: https://github.com/williamboman/mason.nvim
- Force-pushes: https://github.com/mason-org/mason.nvim/activity?activity_type=force_push
- Org repos: https://github.com/orgs/mason-org/repositories
- Commits: [`2a6940af`](https://github.com/mason-org/mason.nvim/commit/2a6940af80375532e5e9e7c1f2fc6319a1b7a69d), [`7c7318e8`](https://github.com/mason-org/mason.nvim/commit/7c7318e8bae7e3536ef6b9e86b9e38e74f2e125e), [`11bf22e1`](https://github.com/mason-org/mason.nvim/commit/11bf22e12bea0b4f3d54105492fd4fa764b897e6), [`24e77d52`](https://github.com/mason-org/mason.nvim/commit/24e77d5289db0f7b6f4b405683047315b66dc75b)
