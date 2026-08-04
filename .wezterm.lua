local wezterm = require("wezterm")
local config = wezterm.config_builder()

-- 起動時に画面が透明なままとなる問題への対処
config.front_end = "WebGpu"

config.launch_menu = {
  {
    label = "cmd",
    args = { "cmd.exe" },
  },
  {
    label = "PowerShell",
    args = { "powershell.exe", "-NoLogo" },
  },
  {
    label = "PowerShell 7",
    args = { "pwsh.exe", "-NoLogo" },
  },
  {
    label = "Git Bash",
    args = {
      "C:\\Program Files\\Git\\bin\\bash.exe",
      "--login",
      "-i",
    },
  },
  {
    label = "cmd admin",
    args = {
      "powershell.exe",
      "-NoProfile",
      "-Command",
      "Start-Process wezterm-gui.exe -Verb RunAs -ArgumentList 'start','--','cmd.exe'",
    },
  },
  {
    label = "PowerShell admin",
    args = {
      "powershell.exe",
      "-NoProfile",
      "-Command",
      "Start-Process wezterm-gui.exe -Verb RunAs -ArgumentList 'start','--','powershell.exe','-NoLogo'",
    },
  },
}

config.mouse_bindings = {
  {
    event = { Down = { streak = 1, button = "Right" } },
    mods = "NONE",
    action = wezterm.action.PasteFrom("Clipboard"),
  },
}
return config
