# Plugin Security Review

Security review of the third-party code the Neovim config runs: all 49 lazy.nvim plugins, reviewed on 2026-12-13 and 2026-12-14.

- **Background:** the [nvim-navbuddy deep dive](./navbuddy-deepdive.md) describes the worm that hit a navbuddy fork and many of its owner's repos.
    - Most checks below come from that case.
- **Reports:** one file per plugin, named `<owner>-<repo>.md`, linked in [Reports](#reports).
- **Pins:** each plugin is pinned in its spec with `commit = "<sha>"`, at the commit the review checked.

## Result

- **49 of 49 plugins are clean.** No plugin was flagged.
- Several reports list weaknesses that are bugs in the plugin, not signs of an attack, as [Findings](#findings) shows.

## Method

Each plugin was checked against a bare clone of its upstream repo, at the tip of its default branch.
Nothing from a clone was run, and no clone was opened in an editor.

| Check | What it looks for |
| --- | --- |
| Owner and repo | Fork, rename, transfer or maintainer handover, and bursts of pushes to the owner's other repos |
| Force-pushes | Rewritten history on the default branch, from the repo's activity page, then `merge-base --is-ancestor` and `diff` on each before/after pair |
| History signatures | Loader files such as `.vscode/` tasks, code hidden after long whitespace, `folderOpen`, obfuscated names, Ethereum addresses, in every commit |
| Files outside Lua | JS, Python, Gradle and `package.json` files at the tip |
| Risky calls | `os.execute`, `jobstart`, `vim.system`, `loadstring`, `curl` and similar, each matched to a documented feature |
| Downloads | Source, version pinning and checksum verification of anything the plugin fetches |

- Three investigator agents checked each plugin in parallel, then a judge cross-checked them and wrote the report.
    - Every report is written by Claude Opus 5.5 as judge.
    - The first 16 plugins were first judged by Kimi K3.1 Pro and then judged again by Claude Opus 5.5.
    - Investigators were Claude Opus 5.5, GLM 5.3 Flash, DeepSeek V4.1 Flash, Kimi K3.1 Pro and Qwen3.8 27B. Each report names the ones that completed.
- The judge checked every red-flag claim, every point the investigators disagreed on and key claims made by only one investigator.
- Every claim in a report carries a link, a SHA or a command output excerpt.
    - Reasoned claims are marked **Inference**, with a confidence.
    - Each report ends with what couldn't be checked.
- The GitHub API was not used.
    - Without a token it allows 60 requests per hour, and the agents ran into that limit.
    - Git data came from the clones, and push history came from github.com activity pages.
    - The first 16 plugins were reviewed before this rule, and some of their reports use API data.

## Findings

No plugin showed malicious code or worm signatures.
These reports list weaknesses and risks:

| Plugin | Finding |
| --- | --- |
| [img-clip.nvim](./hakonharnes-img-clip-nvim.md) | Clipboard URLs and paths go into `sh -c` commands without quote escaping, and `.img-clip.lua` of a project runs without a trust prompt |
| [lspsaga.nvim](./nvimdev-lspsaga-nvim.md) | `gx` on a hover link passes it to `:!xdg-open` with only `#` escaped |
| [nvim-coverage](./andythigpen-nvim-coverage.md) | Python coverage puts buffer names into the command without quotes |
| [mason.nvim](./mason-org-mason-nvim.md) | Tool downloads aren't checksum-verified, and `loadstring` runs on registry templates |
| [nvim-treesitter](./nvim-treesitter-nvim-treesitter.md) | Parser downloads aren't checksummed, and 14 parsers are pinned only to tags |
| [snacks.nvim](./folke-snacks-nvim.md) | `sqlite3.dll` download on Windows isn't verified |
| [nvim-lspconfig](./neovim-nvim-lspconfig.md) | The `gitlab_duo` config runs `curl` for GitLab sign-in |
| [blink.cmp](./saghen-blink-cmp.md) | v1 checks the binary against a checksum from the same release, and v2 downloads through `saghen/blink.lib` with no checksum |
| [plenary.nvim](./nvim-lua-plenary-nvim.md) | The README announces the end of maintenance, so no more security fixes are expected |
| [nvim-navbuddy](./smiteshp-nvim-navbuddy.md) | From 2025-05-01 to 2026-12-13 the README pointed to the infected fork. The config installs the upstream plugin. |
| [nvim-lint](./mfussenegger-nvim-lint.md), [nvim-dap](./mfussenegger-nvim-dap.md) | Development moved to Codeberg, and GitHub is a mirror under the same owner |

- **Remaining exposure:** mostly mason.nvim and nvim-treesitter.
    - Pinning a plugin doesn't pin the tools and parsers it downloads later.
    - The same applies to blink.cmp's prebuilt library.

## Pins

A pin is the commit the review checked.
Plugins that the config constrains to a release are pinned to that release.

| Plugin | Pinned to | Date | Commits behind `HEAD` |
| --- | --- | --- | --- |
| blink.cmp | `v1.10.2` | 2026-04-04 | 275 |
| rustaceanvim | `v8.0.5` | 2026-03-31 | 232 |
| kitty-scrollback.nvim | `v4.3.6` | 2024-06-01 | 83 |
| crates.nvim | `v0.7.1` | 2025-05-28 | 22 |
| lazy.nvim | `v11.17.5` (`stable`) | 2025-11-06 | 4 |

- The review also checked the release each constraint resolves to, so these pins are reviewed code.
- New commits landed after the review on neogit, nvim-web-devicons and nvim-ts-autotag.
    - Those commits are unreviewed.
    - The pins stay at the reviewed commits.
- Counts were taken on 2026-12-14.

## Not Checked

- Commit and tag signatures: `gpg` isn't installed.
- Force-pushes older than the activity page shows: it covers 2023 onward for most repos.
- Binaries and parsers that plugins download at runtime, except the blink.cmp library, which was matched against its published checksum in one report.
- Plugins added to the config after this review.

## Reports

- [matthandzel/taskwarrior.nvim](./matthandzel-taskwarrior-nvim.md)
- [disrupted/blink-cmp-conventional-commits](./disrupted-blink-cmp-conventional-commits.md)
- [andythigpen/nvim-coverage](./andythigpen-nvim-coverage.md)
- [knubie/vim-kitty-navigator](./knubie-vim-kitty-navigator.md)
- [nvim-neotest/nvim-nio](./nvim-neotest-nvim-nio.md)
- [bullets-vim/bullets.vim](./bullets-vim-bullets-vim.md)
- [kristijanhusak/vim-dadbod-completion](./kristijanhusak-vim-dadbod-completion.md)
- [SmiteshP/nvim-navbuddy](./smiteshp-nvim-navbuddy.md)
- [mikesmithgh/kitty-scrollback.nvim](./mikesmithgh-kitty-scrollback-nvim.md)
- [HakonHarnes/img-clip.nvim](./hakonharnes-img-clip-nvim.md)
- [theHamsta/nvim-dap-virtual-text](./thehamsta-nvim-dap-virtual-text.md)
- [saecki/crates.nvim](./saecki-crates-nvim.md)
- [airblade/vim-rooter](./airblade-vim-rooter.md)
- [unblevable/quick-scope](./unblevable-quick-scope.md)
- [SmiteshP/nvim-navic](./smiteshp-nvim-navic.md)
- [kristijanhusak/vim-dadbod-ui](./kristijanhusak-vim-dadbod-ui.md)
- [windwp/nvim-ts-autotag](./windwp-nvim-ts-autotag.md)
- [MunifTanjim/nui.nvim](./muniftanjim-nui-nvim.md)
- [projekt0n/github-nvim-theme](./projekt0n-github-nvim-theme.md)
- [nvim-tree/nvim-web-devicons](./nvim-tree-nvim-web-devicons.md)
- [mfussenegger/nvim-lint](./mfussenegger-nvim-lint.md)
- [rafamadriz/friendly-snippets](./rafamadriz-friendly-snippets.md)
- [nvim-neotest/neotest](./nvim-neotest-neotest.md)
- [mrcjkb/rustaceanvim](./mrcjkb-rustaceanvim.md)
- [rcarriga/nvim-dap-ui](./rcarriga-nvim-dap-ui.md)
- [nvim-lua/plenary.nvim](./nvim-lua-plenary-nvim.md)
- [nvimdev/lspsaga.nvim](./nvimdev-lspsaga-nvim.md)
- [akinsho/bufferline.nvim](./akinsho-bufferline-nvim.md)
- [MeanderingProgrammer/render-markdown.nvim](./meanderingprogrammer-render-markdown-nvim.md)
- [stevearc/conform.nvim](./stevearc-conform-nvim.md)
- [NeogitOrg/neogit](./neogitorg-neogit.md)
- [sindrets/diffview.nvim](./sindrets-diffview-nvim.md)
- [saghen/blink.cmp](./saghen-blink-cmp.md)
- [mfussenegger/nvim-dap](./mfussenegger-nvim-dap.md)
- [lewis6991/gitsigns.nvim](./lewis6991-gitsigns-nvim.md)
- [folke/persistence.nvim](./folke-persistence-nvim.md)
- [tpope/vim-repeat](./tpope-vim-repeat.md)
- [nvim-treesitter/nvim-treesitter-textobjects](./nvim-treesitter-nvim-treesitter-textobjects.md)
- [folke/todo-comments.nvim](./folke-todo-comments-nvim.md)
- [tpope/vim-dadbod](./tpope-vim-dadbod.md)
- [folke/noice.nvim](./folke-noice-nvim.md)
- [folke/trouble.nvim](./folke-trouble-nvim.md)
- [folke/which-key.nvim](./folke-which-key-nvim.md)
- [folke/snacks.nvim](./folke-snacks-nvim.md)
- [nvim-mini/mini.nvim](./nvim-mini-mini-nvim.md)
- [mason-org/mason.nvim](./mason-org-mason-nvim.md)
- [neovim/nvim-lspconfig](./neovim-nvim-lspconfig.md)
- [nvim-treesitter/nvim-treesitter](./nvim-treesitter-nvim-treesitter.md)
- [folke/lazy.nvim](./folke-lazy-nvim.md)
