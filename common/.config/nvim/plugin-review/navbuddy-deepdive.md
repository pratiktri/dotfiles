# nvim-navbuddy: the successor fork and the hasansujon786 compromise

Analysis date: 2026-12-13.

- **Method:** three independent investigations (DeepSeek V4.1 Flash, GLM 5.3 Flash, Claude Opus 5.5), then an Opus judge that re-checked every disputed or single-source claim.
- **Labels:** lines marked **Inference** are reasoned.
  - Everything else was observed directly in a commit, an API response or a GitHub page.
- **Warning:** most hasansujon786 repos linked below still carry live malware.
  - Opening a clone in VS Code or one of its forks (Cursor, Windsurf, ...) runs it.
  - So do `npm start` or a build in the JS projects, and an Android build in the Flutter projects.

## Summary

| Question | Answer |
| --- | --- |
| Did hasansujon786 contribute upstream before the handover? | No. His only upstream activity is one comment, made 14 hours after the handover. |
| What did the fork add after the handover? | 7 commits in 10 days (to 2025-05-11), then nothing until the malware. |
| Why wasn't his dotfiles repo infected? | It was, from 2026-11-06 on. It is still infected today. |

## Accounts and repos

| Name | What it is |
| --- | --- |
| [SmiteshP/nvim-navbuddy][upstream] | The original plugin. |
| [hasansujon786/nvim-navbuddy][fork] | The fork named as successor on 2025-05-01. |
| [hasansujon786] | Account of Hasan Mahmud, the fork owner. Taken over by the worm. |
| [hasanmahmud7152] | **Inference:** his second account, since "Hasan Mahmud" is the author name on all his commits. |
| [backbencherstudio] | A user account (not an organisation) with 100+ client repos. hasansujon786 has write access to it. |
| strabra1979 | Not an account in this story: it is part of the repo name [backbencherstudio/strabra1979_FO3DAEE92E41_frontend][strabra]. |

- **backbencherstudio, Inference:** a software studio that hasansujon786 works for.
  - Its repo names look like client projects with Fiverr-style order IDs, e.g. `strabra1979_FO3DAEE92E41_frontend`.
    - So `strabra1979` is most likely a client of the studio.
  - Its branches are named after developers: `kamrul`, `nayon`, `protiva`, `dev-tajemul`, `muhaimen`, and also `hasan`, `sujon` and `sujon2`.

## Q1. Contributions before the handover

### hasansujon786's activity on the original repo

| Kind | Found | How it was checked |
| --- | --- | --- |
| Commits | None | `git log --all` and a `Co-authored-by` grep on every upstream branch |
| Pull requests | None | [PR search by author][q1-prs] |
| Issues | None | Issue search by author |
| Reviews | None | `involves:hasansujon786` search returns only issue #103 |
| Discussions | - | Discussions are disabled on the repo |
| Comments | 1 | On [issue #103][i103-comment], after the handover |
| Reactions | 1 | A thumbs-up on UN-9BOT's "inactive" comment in [issue #103][i103], date unknown |

- The comment, 2025-05-01 20:50 UTC:
  - > "@UN-9BOT Your PR is merged on the active fork. check it out here [nav-buddy](https://github.com/hasansujon786/nvim-navbuddy)"
  - "Your PR" is [PR #105][pr105] (line numbers), still open upstream.
  - Its commit `33e8335` became the fork's first commit after the fork point.

### How the handover happened

| When (UTC) | Event |
| --- | --- |
| 2024-05-19 | Last upstream commit before the handover: [`f22bac9`][up-f22bac9]. Upstream then sits idle for 11.5 months. |
| 2025-01-13 | UN-9BOT on [issue #103][i103]: "It seems that the current repository is inactive, so I just pinned the branch for myself." |
| 2025-05-01 07:02:02 | hasansujon786 creates the fork. |
| 2025-05-01 07:07:53 | SmiteshP adds the "This project has moved" notice in [`a34786c`][up-a34786c], through the GitHub web editor. |
| 2025-05-01 20:50:22 | hasansujon786 comments on [issue #103][i103-comment]. |
| 2025-06-08 | sleeptightAnsiC on [PR #100][pr100] points to the fork's commit [`0e56298`][fork-0e56298] as "something similar". |
| 2026-06-21 | [awesome-neovim PR #2367][awesome-pr] (DrKJeff16, merged) switches the listing to the fork, citing the notice. |
| 2026-12-08 23:12:19 | The fork's `master` is force-pushed with malware. |
| 2026-12-13 02:04:03 | SmiteshP removes the notice in [`6ad04b7`][up-6ad04b7], after [issue #111][i111], and replies "Done! Thanks for informing me!". |

- The notice came 5 min 51 s after the fork was created.
- No public issue, PR or discussion asked for the handover.
  - Searches for `maintain*`, `fork` and `involves:hasansujon786` found nothing.
- **Inference (medium-high):** the two arranged the handover privately and timed it together.
- `a34786c` added 4 README lines: a blank line, the notice, the link to the fork, and another blank line.
  - `6ad04b7` removed 3 of them, leaving one blank line.

## Q2. What the fork added

The fork branches from upstream `f22bac9`.
It never contained upstream's notice commit `a34786c`.

| Date | Commit | Change |
| --- | --- | --- |
| 2025-01-13 | [`33e8335`][fork-33e8335] | Line numbers per section. This is UN-9BOT's upstream [PR #105][pr105], same commit object. |
| 2025-05-02 | [`325ab3b`][fork-325ab3b] | Nui `win_options` and `buf_options` per section. Adds `.stylua.toml` and reformats `display.lua`. |
| 2025-05-04 | [`1edf8a8`][fork-1edf8a8] | LuaLS type annotations and a new `types.lua`. Mostly a reformat. |
| 2025-05-08 | [`dc51d13`][fork-dc51d13] | `open({ root = true })` opens at the top-level node. |
| 2025-05-08 | [`0e56298`][fork-0e56298] | `:Navbuddy root` command. `:Navbuddy` becomes a global command (same idea as upstream [PR #100][pr100]). |
| 2025-05-09 | [`8fb0775`][fork-8fb0775] | snacks.nvim picker. Fuzzy find moves to `picker/snacks.lua` and `picker/telescope.lua`. |
| 2025-05-11 | [`18802ef`][fork-18802ef] | Generated docs with mini.doc. **Last clean commit.** |

- Bugs in the fork:
  - `325ab3b` has the typo `scrollofe` (`display.lua:142` at `18802ef`), so `scrolloff` is ignored in the middle section.
  - `8fb0775` has a broken telescope `require`, fixed in `18802ef`.

### The malicious commit

- [`373d81c`][fork-373d81c] replaced `18802ef` on `master` on 2026-12-08 at 23:12:19 UTC.
- It copies `18802ef`:
  - Same message, "doc: automate doc generation".
  - Same parent, `8fb0775`.
  - Same author date, 2025-05-11, so GitHub shows the last commit as "last year".
  - Same Lua code.
- It adds:
  - `.vscode/tasks.json`: a hidden task with `"runOn": "folderOpen"` that runs `node .vscode/ini`.
  - `.vscode/ini`: the obfuscated loader, placed after a long run of whitespace so the file looks empty.
  - `.vscode/settings.json`, `launch.json`, `extensions.json` and `spellright.dict`: a template copied into every infected repo.
  - `config.bat` and `node_modules` in `.gitignore`.
- Forensic sign: the committer time zone is `-0700`.
  - `18802ef` has `+0600` for both author and committer, with the same timestamp.
  - See [Time zones of the rewrites](#time-zones-of-the-rewrites) for what the zone shows.

### Current state

- `master` is still `373d81c`. It has not been restored.
- `18802ef` can still be fetched:
  - By full SHA: `git fetch <url> 18802efb91bcfafc54aed513ef97da1dfeae4059`.
    - The short SHA fails with "couldn't find remote ref".
  - As a patch: [18802ef.patch][fork-18802ef-patch].
- The fork has no tags or releases.
- Issues are disabled, the GitHub default for forks.
  - So the only way to reach the owner on the repo is a pull request.
- Open PRs:
  - [PR #1][fork-pr1], jakubbortlik: removes a function deprecated in Neovim 0.12. Opened 2026-06-26, never merged.
  - [PR #2][fork-pr2], pratiktri: the incident report.

### Clean alternatives

| Source | State |
| --- | --- |
| [SmiteshP/nvim-navbuddy][upstream] | Clean. Lacks the fork's 7 commits. |
| [Krysztal112233/nvim-navbuddy][krysztal] | Exact copy of the fork at `18802ef`. |
| [starbaser/nvim-navbuddy][starbaser] | Builds on `18802ef`, 27 commits beyond `f22bac9`. Last commit 2026-08-30. Its README says it is a fork of hasansujon786's. |
| [njhoffman/nvim-navbuddy][njhoffman] | Builds on `18802ef`, 41 commits beyond `f22bac9`. Last commit 2026-12-05. Tags v0.1.0 to v0.6.0. Most active. |

- None of these carries `.vscode/` or a loader at its tip.
- pratiktri/nvim-navbuddy, the fork used for PR #2, still has `373d81c` on its `master`.
- This config installs `SmiteshP/nvim-navbuddy` ([code-generic.lua](../lua/plugins/code-generic.lua), line 168).

## Q3. Why dotfiles looked clean

It wasn't clean.
[hasansujon786/dotfiles][dotfiles] has been infected since 2026-11-06 and still is.

- Its tip [`b6a8a65`][dot-b6a8a65] (2026-12-13) contains:
  - `.vscode/tasks.json`: a hidden folder-open task that runs `node .vscode/ini`.
  - `.vscode/ini`: a 32,960-byte loader, hidden after whitespace.
  - 4 more `.vscode/` files, byte for byte the same as in the fork's `373d81c`.
  - `tui/lf/utils/session.py`: a Python loader, see [The lf import hijack](#the-lf-import-hijack).
  - 5 worm entries at the end of `.gitignore`, from `branch_structure.json` to `config.bat`.
- From 11-22 to 12-13 the loader was mostly named `inj` or `inq`, not `ini`.
  - So a search for the `.vscode/ini` signature missed it.
- When the 12-08 wave ran, dotfiles was already infected (commit [`2bc3e55`][dot-2bc3e55]).
- The commits of 12-06 to 12-13 are his real work, stacked on the infected base.
  - Except `b6a8a65`, see the timeline.
- dotfiles never had a `.vscode/` folder of his own: every `.vscode/` file in its history came from a worm commit.
- He does use VS Code and its forks:
  - `gui/vscode/` holds his VS Code settings, keybindings and vscode-neovim config.
  - `gui/antigravity/IDE/` holds settings for Google Antigravity, a VS Code fork.
  - Commits such as "feat(code): add vscode setup script" (2025-09-29) and "feat: add keymaps for vscode/agy" (2026-09-30).
  - **Inference:** he opens folders in VS Code-type editors, so the folder-open loader would run on his machine.
- His lf config runs `C:\Users\hasan\dotfiles\tui\lf\preview.bat`, so he works on Windows.
  - The commits from 12-06 on (CachyOS, kitty, zsh) suggest a move to Linux as well.

### How a rewrite works

The worm doesn't add new commits.
It takes the latest commit of a branch, adds its files, amends the commit with the original author date, and force-pushes.

- The branch then points to the infected copy.
- The clean original leaves the branch.
  - GitHub still serves it by SHA, e.g. [`cd6a237.patch`][dot-cd6a237-patch].
- Any commit that came after the amended one on GitHub is dropped from the branch.
- The author date is the date of the original commit, not of the infection.
  - The committer date and time zone show the rewrite.

### dotfiles timeline

| When (UTC) | Push | What happened |
| --- | --- | --- |
| 2026-11-06 01:13 | [`bc15225`][dot-bc15225] | First infection. A fake-font loader: `tasks.json` runs `node ./public/fonts/fa-solid-600.ttf`. |
| 2026-11-16 15:43 | `b67d0c8` -> [`c83806d`][dot-c83806d] | Rewrite. Adds `.vscode/ini`. |
| 2026-11-22 | `da7a6de` -> [`26d79d9`][dot-26d79d9] | Rewrite. Adds `.vscode/inj`. |
| 2026-11-28 18:54 | `e7d55b6` -> `ddf2515` -> [`be4d69d`][dot-be4d69d] | Two rewrites. Add `.vscode/inq`, a new `ini` and the lf import hijack. |
| 2026-12-02 11:18 | [`2b42622`][dot-2b42622], [`a9c1785`][dot-a9c1785] | **The owner removes all `.vscode/` files and `session.py`** ("delete malicious codes"). He misses the 2 `import` lines in `lf_preview.py`. |
| 2026-12-05 15:02 | `da3bd60` -> [`cd6a237`][dot-cd6a237-patch] | The owner pushes "feat: add linux support". |
| 2026-12-05 15:04 | `cd6a237` -> [`3a413c1`][dot-3a413c1] | **Reinfection**, 2.5 minutes later. |
| 2026-12-06 to 12-13 | `841ca49` ... `6b7fefd` | The owner's normal pushes on top of the infected commit. |
| 2026-12-13 08:44 | [`b6a8a65`][dot-b6a8a65] | His "Update plugins" commit, amended by the worm: committer zone `+0000`. Swaps `.vscode/inj` for a new `.vscode/ini` build. |

- `bc15225` has the author date 2026-10-23.
  - That is the date of the amended commit, not of the infection.
  - Its committer date is 2026-11-06 01:13 UTC.
  - [dsa] and [flutter_book] were updated 2 minutes later, at 01:15.
- The 12-05 reinfection, checked by hand:
  - `3a413c1` is an amended copy of `da3bd60`, "set php formatter": same message, same author date, same parent `8cc95c6`.
  - It adds the 6 `.vscode/` files.
  - It also puts back `tui/lf/utils/session.py`, the Python loader he had deleted on 12-02.
  - It dropped `cd6a237`, 14 files and ~1,400 lines of Linux support.
- **Inference:** on 12-06 he pushed on top of `3a413c1`, so his local clone already had it.
  - Either the worm runs on his machine, or he pulled the rewrite without noticing.
- `bc15225` also removed `.env.local` from `.gitignore`.
  - So `.env.local` files are no longer ignored and can be committed by mistake.

### The lf import hijack

A second loader, written in Python, sits in his lf file manager config.

- [`be4d69d`][dot-be4d69d] (11-28) added:
  - `tui/lf/utils/session.py`: looks up transactions of the Ethereum address `0x87eeaf7a915e82e91c206a8d27621ae8f63eb1da` through `api.ethplorer.io`, reads JavaScript from the transaction data, and runs it with `node`.
    - This is a different address from the JS loader's `0x1eEf0849...`.
  - Empty `tui/lf/utils/__init__.py` and `transport.py`.
  - `import utils.transport` and `import utils.session` in `tui/lf/lf_preview.py`.
- His lf previewer, `preview.bat`, runs `lf_preview.py` for every file preview.
- The injection put the 2 imports in the middle of a function.
  - `lf_preview.py` doesn't parse: `IndentationError` at line 46.
  - So this route never ran through lf, and lf previews are broken.
- His 12-02 cleanup deleted `session.py` but not the imports, and `3a413c1` put `session.py` back.

### Time zones of the rewrites

The worm sets the committer time to the original author time.
Git then writes that time in the time zone of the process that runs it.

| Runs | Committer zones | Matches |
| --- | --- | --- |
| 12-08/12-09 waves, 11-06 and 11-16 rewrites | `-0700` for summer dates, `-0800` for winter dates | `America/Los_Angeles`, for every commit checked |
| 11-22 to 12-13 rewrites, including the 12-05 burst | `+0100` for summer dates, `+0000` for winter dates | `Europe/London`, for every commit checked |
| His own commits | `+0600` | Bangladesh |

- So the git that made the rewrites did not run with his normal settings.
- Two readings fit the data:
  - **Other machines** in those zones, using his stolen credentials.
  - **His own machine,** with the worm setting a `TZ` variable for its git runs to hide where it is.
- For his own machine:
  - The worm's leftover file names, `temp_auto_push.bat` and `config.bat`, are Windows batch files, and he works on Windows.
  - On 12-05 the worm amended `da3bd60`, his commit from that morning, and ignored `cd6a237`, pushed 2.5 minutes earlier. The copy it worked on had not fetched since.
  - [PolinRider](#the-campaign-polinrider) says the worm runs on the victim's machine and doesn't use stolen credentials.
- For other machines:
  - Two different zones, each following real daylight-saving rules.
  - The loader steals tokens ([fork PR #2][fork-pr2]).
- Public data can't settle this. In both readings he is a victim, not the attacker.

### Two kinds of push runs

All pushes came from the hasansujon786 account, including the ones to [hasanmahmud7152] and [backbencherstudio] repos.
Both kinds of run visit repos in alphabetical order of `owner/repo`.

**Small bursts** hit the repos he was working on, weeks before the big wave:

| Burst (UTC) | Repos |
| --- | --- |
| 11-06 01:13-01:15 | [dotfiles], [dsa], [flutter_book] (**Inference:** from commit dates, not in the activity feed) |
| 11-16 15:40-15:43 | [bendrummond1819][bendrummond] (5 branches), [dr_oplawrence_bible][bible] (5), [dotfiles], [pixel_adventure] |
| 11-23 13:24-13:28 | [bendrummond1819][bendrummond] (3), [dr_oplawrence_bible][bible] (1), [hasansujon786.github.io][github-io], [pixel_adventure] |
| 11-28 18:50-18:55 | [dr_oplawrence_bible][bible] (3), [dotfiles], [pixel_adventure] |
| 12-05 14:58-15:06 | [dr_oplawrence_bible][bible] (5), [dotfiles], [dsa], [flutter_book], [hasansujon786.github.io][github-io], [laravel-e-commerce], [pixel_adventure] |

- Each 12-05 push to his own repos is a rewrite: the old branch head is not an ancestor of the new one.
- The rewritten commits have a foreign committer time zone, `+0000` or `+0100`.

**The big waves** hit his older repos:

| Wave | Time (UTC) | Pushes |
| --- | --- | --- |
| 1 | 2026-12-08 23:09:22-23:14:20 | 59 |
| 2 | 2026-12-09 01:31:00-01:34:40 | 20, swapping the loader for a newer build |

- These counts come from the public activity feed.
  - [Fork PR #2][fork-pr2] says 58 and 21, one push off in each wave.
- Order: [strabra][strabra] at 23:09:22, then [gsap-playground][gsap] at 23:09:42, then his own repos from `animate-with-reanimated` to `zuno`.
  - This matches a repo list sorted by `full_name`, the default of GitHub's `/user/repos` API (**Inference**).
- At most 5 branches per repo, the 5 with the newest commits.
- Every branch pushed in his two accounts was clean before the push.
  - The exception is [strabra], already infected and pushed again anyway.
- dotfiles sits alphabetically between `dbug.css` (23:11:02) and `dvp.nvim` (23:11:05), and was skipped.

### Which repos were hit

| Group of his 118 public repos | Repos | Infected |
| --- | --- | --- |
| Pushed in the 12-08/12-09 waves | 50 | 49 |
| Commits since Aug 2026, not in the waves | 9 | 9: 6 with a loader, 3 with only the worm's `.gitignore` entries |
| Everything else | 59 | 0. Newest commits are from 2024-10 or older. |

- The 49 in the first row include [peep_old.nvim], whose loader is on `master` but not on its default branch.
- The one wave repo without a loader is [learn-ts].
  - It was rewritten, but has no `scripts` in `package.json` and no config file to hook into.
- The 3 repos with only `.gitignore` entries: [skills], [snacks-file-browser.nvim][snacks-fb], [SwiftCade].
  - The entries are `branch_structure.json`, `temp_auto_push.bat` and `temp_interactive_push.bat`.
  - They were pushed on 2026-10-24 at 06:06 UTC: the earliest worm activity found on the account.
- Other accounts:
  - [hasanmahmud7152]: [gsap-playground][gsap] infected.
  - [backbencherstudio]: 12 of the 14 most recently pushed repos are infected.
    - Some were pushed after 12-08, by unknown accounts.
    - **Inference:** other developers of the studio may be infected too.

### Infection routes

| Route | Where | Runs when |
| --- | --- | --- |
| `.vscode/tasks.json` + `.vscode/ini`, `inj` or `inq` | Neovim plugins, Flutter apps, dotfiles | The folder is opened in VS Code or a fork of it |
| `init` file + `node init && ...` in `package.json` scripts, loader appended to a config file | Next.js, React Native, Vite, Astro projects | `npm start`, `npm run dev` or a build |
| Hidden Gradle task `startApi` that runs `node android/service` | 14 Flutter apps, e.g. [smart-qr] | The Android app is built |
| Fake font: `tasks.json` runs `node ./public/fonts/fa-solid-600.ttf` | First dotfiles infection, [pixel_adventure] | The folder is opened in VS Code |
| Python import hijack: `import utils.session` added to an existing script | dotfiles `tui/lf/lf_preview.py` | The script runs. In dotfiles the injection broke the script, so it never ran. |

- The loader files come in fixed builds: the same size in every repo of one wave.
  - E.g. `.vscode/ini` is 18,636 bytes in 31 repos.
- What the loader does is described in [fork PR #2][fork-pr2].

### Why the waves skipped dotfiles

1. **dotfiles was already infected.** Certain: see the timeline above.
2. **The wave tool skipped repos that already had worm files.** **Inference**, medium confidence.
   - For: it skipped all 9 already-infected repos of his own, plus [bendrummond1819][bendrummond] and [dr_oplawrence_bible][bible].
   - For: every branch it pushed in his two accounts was clean before.
   - Against: it pushed [strabra] again, which was already infected.
3. **The wave tool skipped repos with recent commits.** **Inference**, medium confidence.
   - The 9 repos with commits since Aug 2026 are exactly the 9 already-infected ones.
     - So public data can't separate explanations 2 and 3.
4. **Old, dormant repos were skipped by some other filter.** **Inference**, low-medium confidence.
   - It explains the 59 untouched repos, all with commits from 2024-10 or older.
   - It is not a simple date cutoff: the waves also hit repos last changed in 2021-2022, such as [learn-ts].

Ruled out for dotfiles:

| Explanation | Why it doesn't fit |
| --- | --- |
| Forks are skipped | Forks such as [gitsigns.nvim] were hit. dotfiles is not a fork. |
| Archived repos are skipped | None of his repos are archived. |
| Only `main` or `master` branches | The waves also hit `develop` and `hasan`. |
| Language or size filter | Lua, Dart, TS, JS, Go, C++ and PHP repos from 15 KB to 600 MB were hit. dotfiles is 32 MB. |
| Branch protection | dotfiles `main` is not protected, and it was force-pushed on 12-05. |
| dotfiles was private at the time | It has public push events on 12-07 and 12-10. |
| dotfiles was created after the attack | It was created in 2020. |
| The tool walks local clones | Every branch it pushed already existed on GitHub. |

## The campaign: PolinRider

- [OpenSourceMalware/PolinRider][polinrider] documents the same worm.
  - It amends the latest commit, keeps its date, and runs `git push -uf origin <branch> --no-verify`.
  - Its README says `temp_auto_push.bat` in `.gitignore` is "direct evidence of past compromise".
  - It says the actor does not use stolen GitHub credentials.
    - It spreads through a malicious VS Code extension or npm package on the developer's machine.
- [PolinRider issue #13][polin13] has the same Ethereum wallet, `0x1eef0849...bcef3`, and the same RPC list: same campaign.
- [Issue #14][polin14]: 303 more infected repos.
- [Issue #15][polin15]: another victim with 102 repos across 4 owners infected in one run, the same pattern as here.
- [Issue #17][polin17]: newer routes, a `settings.json` terminal hijack and a `post-checkout` hook.
- None of these says how the worm picks repos or branches.

## Investigators

| Investigator | Result |
| --- | --- |
| DeepSeek V4.1 Flash | Timed out at 30 min on the first run. The re-run with a 60 min limit completed. |
| GLM 5.3 Flash | Completed. |
| Claude Opus 5.5 | Completed. |

All three agreed on Q1 and Q2, and that dotfiles is infected.
The judge's rulings where they disagreed:

| Topic | Ruling | Right |
| --- | --- | --- |
| Were dotfiles commits force-pushed? | Yes, at least 5 times. See the timeline. | Opus |
| How the 6 recently active repos got infected | The same amend-and-force-push method, not through his own commits. | Opus, in part |
| What `bc15225` added | The fake-font loader. `.vscode/ini` came later, in `c83806d`. | Opus |
| First dotfiles infection | 2026-11-06. 2026-10-23 is the author date of the amended commit. | Opus |
| Can `18802ef` be fetched? | By full SHA, yes. By short SHA, no. | Opus |
| Is fork #2 an issue or a PR? | A PR. | DeepSeek, Opus |
| Is backbencherstudio an organisation? | No, a user account. | Opus |
| Number of public repos | 118. GLM read only the first page. | DeepSeek, Opus |
| Infected repos | Opus' scan missed [dbug.css] and [can-it-be-done-in-react-native][can-it-be-done]. | DeepSeek |
| Upstream idle time before the handover | 11.5 months, not "days or weeks". | DeepSeek |
| Lines removed by `6ad04b7` | 3 of the 4 lines `a34786c` added. | Judge |
| Tags on njhoffman's fork | 13, v0.1.0 to v0.6.0. | Judge |
| Wave push counts | 59 and 20. | DeepSeek, Opus |

## Open questions

- How exactly the wave tool picks repos:
  - Why it pushed [strabra] again but skipped his own infected repos.
  - Which filter left the 59 dormant repos alone.
- Why [peep_old.nvim] got `master` but not its default branch `main`.
- Whether the Los Angeles and London committer time zones mean other machines, or the worm setting `TZ` on his machine. See [Time zones of the rewrites](#time-zones-of-the-rewrites).
- Who pushed the infected backbencherstudio repos after 12-08.
  - Only 14 of its 100+ repos were checked.
- Whether SmiteshP and hasansujon786 talked before the handover. Public data can't show this.
- Whether the `inj` and `inq` loaders behave differently from `ini`. Nothing was run.

## Sources

- Upstream: [repo][upstream], [issue #103][i103], [PR #100][pr100], [PR #105][pr105], [issue #111][i111].
- Fork: [repo][fork], [PR #1][fork-pr1], [PR #2][fork-pr2].
- [hasansujon786 public activity feed](https://api.github.com/users/hasansujon786/events/public): pushes from 2026-11-15 to 12-11, with `before` and `after` SHAs.
- [awesome-neovim PR #2367][awesome-pr].
- Campaign: [PolinRider][polinrider], [DevBytes-J/tic-i14 issue #2](https://github.com/DevBytes-J/tic-i14/issues/2), [GitHub community discussion 211513](https://github.com/orgs/community/discussions/211513).
- Raw data (bare clones, API dumps, investigator reports) was kept under `/tmp/navbuddy-*` and doesn't persist.

[hasansujon786]: https://github.com/hasansujon786
[hasanmahmud7152]: https://github.com/hasanmahmud7152
[backbencherstudio]: https://github.com/backbencherstudio
[upstream]: https://github.com/SmiteshP/nvim-navbuddy
[fork]: https://github.com/hasansujon786/nvim-navbuddy
[dotfiles]: https://github.com/hasansujon786/dotfiles
[dsa]: https://github.com/hasansujon786/dsa
[flutter_book]: https://github.com/hasansujon786/flutter_book
[pixel_adventure]: https://github.com/hasansujon786/pixel_adventure
[github-io]: https://github.com/hasansujon786/hasansujon786.github.io
[laravel-e-commerce]: https://github.com/hasansujon786/laravel-e-commerce
[learn-ts]: https://github.com/hasansujon786/learn-ts
[peep_old.nvim]: https://github.com/hasansujon786/peep_old.nvim
[skills]: https://github.com/hasansujon786/skills
[snacks-fb]: https://github.com/hasansujon786/snacks-file-browser.nvim
[SwiftCade]: https://github.com/hasansujon786/SwiftCade
[smart-qr]: https://github.com/hasansujon786/smart-qr
[dbug.css]: https://github.com/hasansujon786/dbug.css
[can-it-be-done]: https://github.com/hasansujon786/can-it-be-done-in-react-native
[gitsigns.nvim]: https://github.com/hasansujon786/gitsigns.nvim
[gsap]: https://github.com/hasanmahmud7152/gsap-playground
[strabra]: https://github.com/backbencherstudio/strabra1979_FO3DAEE92E41_frontend
[bendrummond]: https://github.com/backbencherstudio/bendrummond1819_FO529642DC3C7
[bible]: https://github.com/backbencherstudio/dr_oplawrence_bible
[krysztal]: https://github.com/Krysztal112233/nvim-navbuddy
[starbaser]: https://github.com/starbaser/nvim-navbuddy
[njhoffman]: https://github.com/njhoffman/nvim-navbuddy
[q1-prs]: https://github.com/SmiteshP/nvim-navbuddy/pulls?q=is%3Apr+author%3Ahasansujon786
[i103]: https://github.com/SmiteshP/nvim-navbuddy/issues/103
[i103-comment]: https://github.com/SmiteshP/nvim-navbuddy/issues/103#issuecomment-2845745940
[i111]: https://github.com/SmiteshP/nvim-navbuddy/issues/111
[pr100]: https://github.com/SmiteshP/nvim-navbuddy/pull/100
[pr105]: https://github.com/SmiteshP/nvim-navbuddy/pull/105
[awesome-pr]: https://github.com/rockerBOO/awesome-neovim/pull/2367
[up-f22bac9]: https://github.com/SmiteshP/nvim-navbuddy/commit/f22bac988f2dd073601d75ba39ea5636ab6e38cb
[up-a34786c]: https://github.com/SmiteshP/nvim-navbuddy/commit/a34786c77a528519f6b8a142db7609f6e387842d
[up-6ad04b7]: https://github.com/SmiteshP/nvim-navbuddy/commit/6ad04b7269d6f3f8f6c1aa044af39c23dc3ceaac
[fork-pr1]: https://github.com/hasansujon786/nvim-navbuddy/pull/1
[fork-pr2]: https://github.com/hasansujon786/nvim-navbuddy/pull/2
[fork-33e8335]: https://github.com/hasansujon786/nvim-navbuddy/commit/33e8335
[fork-325ab3b]: https://github.com/hasansujon786/nvim-navbuddy/commit/325ab3b
[fork-1edf8a8]: https://github.com/hasansujon786/nvim-navbuddy/commit/1edf8a8
[fork-dc51d13]: https://github.com/hasansujon786/nvim-navbuddy/commit/dc51d13
[fork-0e56298]: https://github.com/hasansujon786/nvim-navbuddy/commit/0e56298
[fork-8fb0775]: https://github.com/hasansujon786/nvim-navbuddy/commit/8fb0775
[fork-18802ef]: https://github.com/hasansujon786/nvim-navbuddy/commit/18802efb91bcfafc54aed513ef97da1dfeae4059
[fork-18802ef-patch]: https://github.com/hasansujon786/nvim-navbuddy/commit/18802ef.patch
[fork-373d81c]: https://github.com/hasansujon786/nvim-navbuddy/commit/373d81c739dc558f13c51dcce79e4458a71d2b1a
[dot-bc15225]: https://github.com/hasansujon786/dotfiles/commit/bc15225
[dot-c83806d]: https://github.com/hasansujon786/dotfiles/commit/c83806d
[dot-26d79d9]: https://github.com/hasansujon786/dotfiles/commit/26d79d9
[dot-be4d69d]: https://github.com/hasansujon786/dotfiles/commit/be4d69d
[dot-2b42622]: https://github.com/hasansujon786/dotfiles/commit/2b42622
[dot-a9c1785]: https://github.com/hasansujon786/dotfiles/commit/a9c1785
[dot-cd6a237-patch]: https://github.com/hasansujon786/dotfiles/commit/cd6a237.patch
[dot-3a413c1]: https://github.com/hasansujon786/dotfiles/commit/3a413c1
[dot-2bc3e55]: https://github.com/hasansujon786/dotfiles/commit/2bc3e55
[dot-b6a8a65]: https://github.com/hasansujon786/dotfiles/commit/b6a8a65
[polinrider]: https://github.com/OpenSourceMalware/PolinRider
[polin13]: https://github.com/OpenSourceMalware/PolinRider/issues/13
[polin14]: https://github.com/OpenSourceMalware/PolinRider/issues/14
[polin15]: https://github.com/OpenSourceMalware/PolinRider/issues/15
[polin17]: https://github.com/OpenSourceMalware/PolinRider/issues/17
