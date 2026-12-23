# Neovim Config!

## Prerequisites

Things you need installed in your OS to use this setup

-   [git](https://git-scm.com/downloads)
-   [nvim](https://neovim.io/)
-   [rg](https://github.com/BurntSushi/ripgrep)
-   [Tree-sitter CLI](https://github.com/nvim-treesitter/nvim-treesitter#requirements) 0.26.1 or later, plus a C compiler, `curl`, and `tar` for parser installation

On macOS, install the CLI with `brew install tree-sitter-cli`. The `tree-sitter`
Homebrew package provides only the library. Check the executable with `tree-sitter --version`.

## How to use

Move any existing `~/.config/nvim` aside first. From the repository root, link
the config and open the nfnl project file without loading your normal setup.

```bash
mkdir -p "$HOME/.config"
ln -s "$PWD/.config/nvim" "$HOME/.config/nvim"
nvim -u NONE .config/nvim/.nfnl.fnl
```

Review the file (currently `{}`, which uses nfnl defaults), run `:trust`, then
`:q`. Repeat this step if the file changes or you move the checkout. Without
trust, nfnl skips compilation on save.

Start `nvim` normally. If the generated `lua/config/init.lua` is missing,
startup installs nfnl in Lazy's plugin directory and compiles the Fennel
sources before loading the config. Lazy then installs the remaining plugins.
Run `:MasonJergInstallAll` to install the configured language tools.

TokyoNight follows Neovim's `background` setting, so a light terminal can
select the day theme. Use `:set background=dark` for a dark theme.

## Rebuild the Fennel config

After editing Fennel outside Neovim, run this from the repository root.

```bash
nvim -l .config/nvim/compile.lua
```

This regenerates Lua without opening buffers or running save hooks. It exits
nonzero on compilation errors or an untrusted project file. In CI, for a
reviewed checkout, run `nvim --headless -u NONE -i NONE .config/nvim/.nfnl.fnl +trust +qa`
before compiling.

From a Fennel buffer, the orphan commands default to the buffer's project.
With Neovim's working directory at the repository root, run
`:NfnlFindOrphans .config/nvim` to list generated Lua whose Fennel source was
removed. Review the list before running `:NfnlDeleteOrphans .config/nvim`.

## Install Tree-sitter parsers

After installing the plugins, run `:JamisonTSInstall` to install the configured parsers.
Run `:JamisonTSUpdate` after updating `nvim-treesitter` to update those parsers.
Both commands wait up to five minutes. Use `:messages` for installation errors
and `:checkhealth nvim-treesitter` to check dependencies and installed parsers.

## Review the current PR

On a branch with a GitHub PR, press `Space g p` or run `:DiffviewPR`.
This requires [GitHub CLI](https://cli.github.com/) authenticated with `gh auth login`.
The command reads the PR's target from GitHub, fetches its target commit, and opens
Diffview against the common ancestor with editable local files. Local edits appear
alongside committed changes. If GitHub cannot find a PR, the command reports the
error instead of choosing a default branch.
