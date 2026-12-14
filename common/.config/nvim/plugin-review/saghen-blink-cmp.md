# saghen/blink.cmp

Reviewed 2026-12-14 at [`548789e0`](https://github.com/saghen/blink.cmp/commit/548789e0c5c799405d78fca3c89b2f855c1e5d10) on `main`.
The config pins `version = "1.*"`, so the code that runs is tag [`v1.10.2`](https://github.com/saghen/blink.cmp/releases/tag/v1.10.2) ([`78336bc8`](https://github.com/saghen/blink.cmp/commit/78336bc89ee5365633bcf754d93df01678b5c08f)), also checked.
Judge: Claude Opus 5.5. Investigators: GLM 5.3 Flash, Kimi K3.1 Pro, Claude Opus 5.5.

## Verdict

**Clean**: no loader files, hidden code or worm signs in any commit or force-push, and the v1 binary download is pinned to the git tag and SHA-256 checked.

| Check | Result |
| --- | --- |
| Owner and repo | Same owner (Liam Dyer / saghen) since 2024-05-13, not a fork, no redirect |
| Force-pushes | 250 recorded, 43 on `main` (last 2026-02-03), all ordinary dev rewrites |
| History signatures | No loader files, whitespace-hidden code, `folderOpen`, obfuscation or Ethereum addresses |
| Files outside Lua | Rust sources, `build.rs`, CI workflows, VitePress docs in `doc/` |
| Risky calls | `curl`, `sha256sum`, `git`, `cc -dumpmachine`, `cargo`, all for the fuzzy library |
| Downloads | v1: own release asset for the checked-out tag, SHA-256 checked. v2 (`main`): via `saghen/blink.lib`, no checksum |

## Findings

### Force-pushes to `main` are ordinary rewrites

- The [force-push activity](https://github.com/saghen/blink.cmp/activity?activity_type=force_push) lists 250 force-pushes over 9 pages, 43 on `refs/heads/main` (w2).
- Judge check: [`6f49a14`](https://github.com/saghen/blink.cmp/commit/6f49a14f533f9d33ae3b83ca7e72e78326c30670) is not an ancestor of [`cc824ec`](https://github.com/saghen/blink.cmp/commit/cc824ec85b789a54d05241389993c6ab8c040810), and `cc824ec` is in `main`: a real rewrite on 2026-02-03.
    - It dropped a "bump version to 1.9.0" commit. The diff touches only `CHANGELOG.md` and `flake.nix`.
- Dates of the 43: 24 in 2024-10 (release CI being set up), then 0-5 a month, 1 in 2026-02.
- Judge check: across all 43 before/after pairs, the only changed files that aren't `.lua`, `.rs`, `.md`, `.nix`, `.toml` or `.lock` are `release.yaml`, `.gitignore`, `build-ffi-bindings.sh`, `doc/blink-cmp.txt`, a LICENSE and a demo video.
    - `release.yaml` changes are toolchain and artifact-path edits. `.gitignore` adds `target/`, `.archive.lua`, `dual/`. `build-ffi-bindings.sh` is a 2024-07 FFI bindings generator.
- Fact. **Inference** (high confidence): iterative development by the owner, not the navbuddy worm pattern.

### v1 download is pinned and checksum-checked

- [`fuzzy/download/init.lua`](https://github.com/saghen/blink.cmp/blob/v1.10.2/lua/blink/cmp/fuzzy/download/init.lua) builds `https://github.com/saghen/blink.cmp/releases/download/<tag>/<triple>.so` from `git describe --tags --exact-match`.
- [`fuzzy/download/files.lua`](https://github.com/saghen/blink.cmp/blob/v1.10.2/lua/blink/cmp/fuzzy/download/files.lua) compares `sha256sum` output with the release's `.sha256` file.
- [`release.yaml`](https://github.com/saghen/blink.cmp/blob/v1.10.2/.github/workflows/release.yaml) generates the `.sha256` files in CI.
- GitHub's [asset listing](https://github.com/saghen/blink.cmp/releases/expanded_assets/v1.10.2) shows `x86_64-unknown-linux-gnu.so` digest `sha256:1b09e702955be4e2565206d8649db674ccb77477495ed787868f451bf33cea2f`, uploaded 27 minutes after the tag, not replaced since (w3).
- The checksum proves integrity, not authenticity: whoever can change release assets can change both files.

### v2 on `main` drops the checksum (informational)

- `main` (v2) delegates downloads to [`saghen/blink.lib`](https://github.com/saghen/blink.lib), same owner.
- Judge check: `git grep -il 'sha256\|checksum'` at blink.lib tip [`e53ebc7`](https://github.com/saghen/blink.lib/commit/e53ebc7dbb1794c97788c85c7c6100c0403ff586) hits only `flake.lock`. [`downloader.lua`](https://github.com/saghen/blink.lib/blob/main/lua/blink/download/downloader.lua) just runs `curl`.
- Doesn't affect this config (`1.*`). Re-check before moving to v2.
- **Inference** (high confidence): a dropped integrity check, not malice.

## Not Checked

- Downloading the `.so` and `.sha256`: `release-assets.githubusercontent.com` timed out or reset for all 3 investigators, so the bytes weren't compared with GitHub's digest. Not retried, per the rules.
- PGP signature on tag `v1.10.2`: `gpg` is not installed.

## Investigators

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| Force-pushes on `main` | Activity page unreadable | 43 of 250 | None (filtered page) | w2 is right. w3's `ref=main` page held no events, and git confirms `main` rewrites. All benign. |
| blink.lib checksum | Missing | Not checked | Not checked | Confirmed missing, v2 only |

## Sources

- [Repo](https://github.com/saghen/blink.cmp) and [owner repos](https://github.com/saghen?tab=repositories)
- [Force-push activity](https://github.com/saghen/blink.cmp/activity?activity_type=force_push)
- [Release `v1.10.2`](https://github.com/saghen/blink.cmp/releases/tag/v1.10.2) and [its assets](https://github.com/saghen/blink.cmp/releases/expanded_assets/v1.10.2)
- [`main` tip `548789e0`](https://github.com/saghen/blink.cmp/commit/548789e0c5c799405d78fca3c89b2f855c1e5d10)
- [Rewrite `6f49a14...cc824ec`](https://github.com/saghen/blink.cmp/compare/6f49a14f533f9d33ae3b83ca7e72e78326c30670...cc824ec85b789a54d05241389993c6ab8c040810)
- [saghen/blink.lib](https://github.com/saghen/blink.lib)
