-- Used by init.lua on first launch and by `nvim -l .config/nvim/compile.lua`.
local script = debug.getinfo(1, "S").source:sub(2)
local root = vim.fs.dirname(assert(vim.uv.fs_realpath(script)))

-- Lazy needs the compiled plugin list, so install nfnl in its final location first.
local nfnl = vim.fn.stdpath("data") .. "/lazy/nfnl"
if not vim.uv.fs_stat(nfnl) then
  local output = vim.fn.system({
    "git", "clone", "--filter=blob:none", "https://github.com/Olical/nfnl.git", nfnl,
  })
  assert(vim.v.shell_error == 0, "Failed to install nfnl: " .. output)
end
vim.opt.rtp:prepend(nfnl)

local project = require("nfnl.config")["find-and-load"](root)
assert(project.config, "Cannot load " .. root .. "/.nfnl.fnl. Review it and run :trust, then retry.")
local results = require("nfnl.compile")["all-files"](project)
local compiled = 0
for _, result in ipairs(results) do
  if result.status == "ok" then
    compiled = compiled + 1
  elseif result.status ~= "nfnl-config-is-not-compiled" and result.status ~= "macros-are-not-compiled" then
    error(result["source-path"] .. ": " .. (result.error or result.status))
  end
end
assert(compiled > 0, "No Fennel files compiled in " .. root)
print(("Compiled %d Fennel files"):format(compiled))
