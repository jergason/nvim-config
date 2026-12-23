-- Entrypoint for my Neovim configuration!
local fn = vim.fn
local config_path = fn.stdpath("config")

-- The plugin list itself is written in Fennel.
if not vim.uv.fs_stat(config_path .. "/lua/config/init.lua") then
  dofile(config_path .. "/compile.lua")
end

-- Bootstrap lazy.nvim
local lazypath = fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

-- Add compiled Lua output directory to package path
package.path = config_path .. "/lua/?.lua;" .. config_path .. "/lua/?/init.lua;" .. package.path

-- generate helptags for stuff that we don't install directly w/ lazy
local function safe_helptags(dir)
  if fn.isdirectory(dir) == 1 then
    pcall(vim.cmd.helptags, dir)
  end
end

safe_helptags(config_path .. "/doc")
safe_helptags(lazypath .. "/doc")

-- Load config from compiled Lua output
require('config.init')
