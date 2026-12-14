# MattHandzel/taskwarrior.nvim

Reviewed 2026-12-14 at [`8dce054`](https://github.com/MattHandzel/taskwarrior.nvim/commit/8dce054ed836b540e399ddfa41cd4b39f45e9ca6) on `main`.
Judge: Claude Opus 5.5. Investigators: w1 (GLM 5.3 Flash), w2 (DeepSeek V4.1 Flash), w3 (Claude Opus 5.5).

## Verdict

**Clean**: one author, no force-pushes, no loader files or hidden code, and every process call matches a documented feature.

| Check | Result |
| --- | --- |
| Owner and repo | Same owner (`MattHandzel`) since creation 2026-03-22, not a fork |
| Force-pushes | None: force-push activity page (period "all") has an empty list |
| History signatures | 106 commits, all by `handzelmatthew@gmail.com`, zone `-0700` |
| Loader files and hidden code | None in any commit |
| Files outside Lua | Demo and test shell scripts, VHS tapes, media, `.githooks/pre-commit`, CI |
| Risky calls | `task`, `cp -a` backup, `git describe`, `claude` and `bash` terminals, opt-in `curl` |
| Downloads | None from plugin code. No `build` hook |

## Findings

### Release tag `v1.4.1` was moved twice

- The push activity page shows `refs/tags/v1.4.1` deleted and re-pushed on 2026-05-05 (w2).
- The current tag object says so itself: "re-tagged 3x with progressive fixes" ([v1.4.1](https://github.com/MattHandzel/taskwarrior.nvim/releases/tag/v1.4.1)).
- It now points at [`683e646`](https://github.com/MattHandzel/taskwarrior.nvim/commit/683e64658deee5d65f3f0c268f0a9382fec1c71f), an ancestor of `main`.
- Why it matters: users who fetched `v1.4.1` at different times could have got different trees. This config tracks `main`, not the tag.
- Fact: the re-tag happened. **Inference** (high confidence): the author was fixing CI and the LuaRocks publish. Commit messages in the activity page describe `git push origin :refs/tags/v1.4.1` "to retrigger the LuaRocks publish".

### One commit has an author date 3 months before its commit date

- [`9b61e41`](https://github.com/MattHandzel/taskwarrior.nvim/commit/9b61e41541bdd63c26550ee61ff2c913b520dc92): authored 2026-05-19, committed 2026-08-16, both `-0700`, same person.
- It touches only `demo/assets/launch.{gif,mp4}`, `demo/sources/demo-init.lua` and `demo/sources/launch.tape`. Neovim loads none of these.
- **Inference** (high confidence): a local rebase before a release, not a rewrite. The repo has no force-pushes and no loader files.

### Opt-in network call in `:TwFeedback`

- [`feedback.lua#L303`](https://github.com/MattHandzel/taskwarrior.nvim/blob/8dce054ed836b540e399ddfa41cd4b39f45e9ca6/lua/taskwarrior/feedback.lua#L303) runs `curl -X POST` to `feedback_endpoint`.
- The default is `nil` ([`config.lua#L212`](https://github.com/MattHandzel/taskwarrior.nvim/blob/8dce054ed836b540e399ddfa41cd4b39f45e9ca6/lua/taskwarrior/config.lua#L212)). The "Send" choice only appears when it is set.
- Fact: with default settings the plugin makes no HTTP request.

## Not Checked

- The 2 deleted `v1.4.1` tag targets: they are no longer reachable, so their trees are unknown (w2).
- Pushes older than the activity page's first page (about 2026-04-20). The page needs a cursor for older entries (w2).
- Binary demo assets (`*.gif`, `*.mp4`, `*.png`). Neovim doesn't load them.
- Commit signatures: `gpg` isn't installed. Only the 4 GitHub web merges are signed.

## Investigators

All 3 found the plugin clean. They differed only in coverage.

| Point | w1 | w2 | w3 | Ruling |
| --- | --- | --- | --- | --- |
| `v1.4.1` re-tag | Not mentioned | Finding | Not mentioned | Confirmed from the tag message and activity page. Benign |
| `9b61e41` date gap | Benign rebase | Benign rebase | Benign rebase | Confirmed: demo files only |
| Number of `main` pushes | Not counted | 23 pushes | 20 pushes | Activity cache: 19 `push`, 4 `pr_merge`. None forced |

## Sources

- Repo: https://github.com/MattHandzel/taskwarrior.nvim
- Tip commit: https://github.com/MattHandzel/taskwarrior.nvim/commit/8dce054ed836b540e399ddfa41cd4b39f45e9ca6
- Commit `9b61e41`: https://github.com/MattHandzel/taskwarrior.nvim/commit/9b61e41541bdd63c26550ee61ff2c913b520dc92
- Release `v1.4.1`: https://github.com/MattHandzel/taskwarrior.nvim/releases/tag/v1.4.1
- Force-push activity: https://github.com/MattHandzel/taskwarrior.nvim/activity?activity_type=force_push
- Push activity: https://github.com/MattHandzel/taskwarrior.nvim/activity
- Process calls: [command.lua](https://github.com/MattHandzel/taskwarrior.nvim/blob/8dce054ed836b540e399ddfa41cd4b39f45e9ca6/lua/taskwarrior/command.lua), [apply.lua](https://github.com/MattHandzel/taskwarrior.nvim/blob/8dce054ed836b540e399ddfa41cd4b39f45e9ca6/lua/taskwarrior/apply.lua), [delegate.lua](https://github.com/MattHandzel/taskwarrior.nvim/blob/8dce054ed836b540e399ddfa41cd4b39f45e9ca6/lua/taskwarrior/delegate.lua), [feedback.lua](https://github.com/MattHandzel/taskwarrior.nvim/blob/8dce054ed836b540e399ddfa41cd4b39f45e9ca6/lua/taskwarrior/feedback.lua), [tutor/init.lua](https://github.com/MattHandzel/taskwarrior.nvim/blob/8dce054ed836b540e399ddfa41cd4b39f45e9ca6/lua/taskwarrior/tutor/init.lua)
