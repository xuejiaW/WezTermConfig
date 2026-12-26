local wezterm = require 'wezterm'
local platform = require 'platform'
local M = {}

function M.apply_to_config(config)
  local home = wezterm.home_dir
  local roots = {
    home .. '/Github/wezterm-opener',
    home .. '/Dropbox/Projects/wezterm-opener',
    home .. '/Library/CloudStorage/Dropbox/Projects/wezterm-opener',
  }
  if platform.is_windows then table.insert(roots,1,'D:/Github/wezterm-opener') end
  local override = os.getenv('WEZTERM_OPENER_DIR')
  if override and override ~= '' then roots = {override} end
  for _,root in ipairs(roots) do
    local load = loadfile(root .. '/plugin/init.lua')
    if load then
      local ok,err = pcall(function()
        load().apply_to_config(config,{
          root=root, primary=platform.primary_mod,
          split={direction='Right',size=0.45},
        })
      end)
      if not ok then wezterm.log_warn('Opener unavailable: ' .. tostring(err)) end
      return
    end
  end
end

return M
