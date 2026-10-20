# Papercuts

Small frictions whose plausible fixes would change version-controlled files in this repository. Logged via `papercuts`.

2026-07-17T21:04:44.454Z - gpt-5 - Jamison Dance

Out-of-band Fennel changes currently require force-saving the source through Neovim to regenerate compiled Lua; this can collide with an active swapfile and trigger unrelated save hooks like LSP formatting. Add a documented noninteractive nfnl compile/check command for agent and CI use.

2026-08-17T18:58:01.239Z - gpt-5.6 - Jamison Dance

Terraform brace matching is broken because nvim-tree-pairs overrides `%` but does not move on Terraform brace nodes. Remove that override for terraform/hcl buffers, or remove nvim-tree-pairs if its broader node motion is not wanted.

2026-09-03T18:23:42.171Z - gpt-5.6 - Jamison Dance

scripts/verify-mermaid.lua only formats a simple unlabeled edge, so it does not catch MermaidFormat corrupting labeled dotted edges such as `-. "label" .->`. Add representative formatter cases or run the formatter over a realistic fixture before lint and render checks.

2026-09-07T15:40:27.327Z - gpt-6 - Jamison Dance

The README does not explain that nfnl orphan commands search from Neovim’s working directory, while save-time detection uses the Fennel project root. Document passing the .config/nvim directory to :NfnlFindOrphans and :NfnlDeleteOrphans so running them from the repository root works.

2026-09-07T15:45:26.204Z - gpt-6 - Jamison Dance

init.lua bootstraps nfnl under stdpath("data")/nfnl, while plugin.fnl also installs it through Lazy under lazy/nfnl. These copies currently have different orphan-detection behavior; consolidate installation so startup and isolated checks use the same version.

2026-09-07T16:12:28.967Z - gpt-6 - Jamison Dance

The Neovim audit found misplaced lua_ls settings at the top level of lspconfig.fnl, a configured but missing luacheck executable, and missing javascriptreact/typescriptreact entries in the custom ftplugin loader. Nest Lua settings under settings.Lua, align tool installation with EFM configuration, and apply the JS folding setup to React filetypes.

2026-09-07T16:12:56.274Z - gpt-6 - Jamison Dance

Terraform LSP logs show indexing through node_modules and nested .claude/worktrees, with 368,263 retained stderr records mentioning node_modules. Configure terraformls init_options.indexing exclusions and review root selection so opening Terraform in a monorepo does not scan dependency and nested checkout trees.

2026-09-07T16:12:56.388Z - gpt-6 - Jamison Dance

lspconfig.fnl installs an unfiltered buffer-local <leader>lf mapping in on_attach, overriding the global EFM-only formatter mapping. Use one formatter selection function for both manual formatting and format-on-save to avoid different or multiple formatters handling the same buffer.

2026-09-07T16:12:56.498Z - gpt-6 - Jamison Dance

init.lua requires generated config.init before any first-run Fennel compilation, but the generated Lua is gitignored and the README still describes aniseed. Document and implement a clean-checkout bootstrap that compiles Fennel before loading the configuration.

2026-09-07T17:08:14.471Z - gpt-6 - Jamison Dance

The global EFM BufWritePre callback attempts formatting even in buffers with no matching formatter; saving a plain text file emits "Format request failed, no matching language servers." Skip format-on-save when the current buffer has no attached EFM client that supports formatting.

2026-09-07T17:51:20.146Z - gpt-6 - Jamison Dance

The custom FileType loader in .config/nvim/fnl/config/init.fnl uses a case-sensitive table lookup after Neovim matches the autocmd without regard to case. Neogit sets NeogitStatus, but the table only has neogitstatus, so opening its status buffer fails; make dispatch use consistent casing.

2026-09-07T18:19:46.562Z - gpt-6 - Jamison Dance

The custom FileType table in .config/nvim/fnl/config/init.fnl also uses outline, but the installed symbols-outline.nvim sets Outline. Change that key to Outline while retaining the lowercase module value to prevent the same nil lookup as NeogitStatus.

2026-09-11T14:45:47.220Z - gpt-6 - Jamison Dance

The TokyoNight setup in .config/nvim/fnl/config/plugin.fnl left background unset, so a light terminal selected tokyonight-day at startup. Set background explicitly for a fixed dark theme, or document terminal-driven selection when automatic switching is wanted.

