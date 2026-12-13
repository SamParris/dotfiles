local wezterm = require("wezterm")

local config = wezterm.config_builder()

-- Platform
local is_windows = wezterm.target_triple:find("windows") ~= nil
local is_linux = wezterm.target_triple:find("linux") ~= nil

-- Shell
if is_windows then
    config.default_prog = { "pwsh.exe", "-NoLogo" }
elseif is_linux then
    config.default_prog = { "/bin/bash", "-l" }
end

-- Appearance
config.font = wezterm.font("JetBrainsMono NF")
config.font_size = 13
config.color_scheme = "Tokyo Night Storm"

-- Window
config.window_decorations = "TITLE|RESIZE"
config.hide_tab_bar_if_only_one_tab = false
config.use_fancy_tab_bar = true
config.enable_scroll_bar = false
-- Size in characters, not pixels: it follows the font size
config.initial_rows = 55
config.initial_cols = 240

-- Open the first window in the middle of the screen
wezterm.on("gui-startup", function(cmd)
    local _, _, window = wezterm.mux.spawn_window(cmd or {})
    local gui = window:gui_window()
    local screen = wezterm.gui.screens().active
    local size = gui:get_dimensions()
    gui:set_position(
        math.floor(screen.x + (screen.width - size.pixel_width) / 2),
        math.floor(screen.y + (screen.height - size.pixel_height) / 2)
    )
end)

config.window_padding = {
    left = 10,
    right = 10,
    top = 10,
    bottom = 10,
}

config.tab_max_width = 32
config.adjust_window_size_when_changing_font_size = false

-- Behaviour
config.audible_bell = "Disabled"

-- Launch Menu
config.launch_menu = {}

if is_windows then
    table.insert(config.launch_menu, {
        label = "PowerShell",
        args = { "pwsh.exe", "-NoLogo" },
    })

    table.insert(config.launch_menu, {
        label = "Windows PowerShell",
        args = { "powershell.exe", "-NoLogo" },
    })

    table.insert(config.launch_menu, {
        label = "Command Prompt",
        args = { "cmd.exe" },
    })
elseif is_linux then
    table.insert(config.launch_menu, {
        label = "Bash",
        args = { "/bin/bash", "-l" },
    })

    table.insert(config.launch_menu, {
        label = "PowerShell",
        args = { "pwsh", "-NoLogo" },
    })
end

-- Keybindings
local act = wezterm.action
config.leader = { key = "a", mods = "CTRL", timeout_milliseconds = 1000 }

config.keys = {
    {
        key = "r",
        mods = "CTRL|SHIFT",
        action = act.ReloadConfiguration,
    },
    {
        key = "\\",
        mods = "LEADER",
        action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }),
    },
    {
        key = "-",
        mods = "LEADER",
        action = act.SplitVertical({ domain = "CurrentPaneDomain" }),
    },
    {
        key = "h",
        mods = "LEADER",
        action = act.ActivatePaneDirection("Left"),
    },
    {
        key = "j",
        mods = "LEADER",
        action = act.ActivatePaneDirection("Down"),
    },
    {
        key = "k",
        mods = "LEADER",
        action = act.ActivatePaneDirection("Up"),
    },
    {
        key = "l",
        mods = "LEADER",
        action = act.ActivatePaneDirection("Right"),
    },
    {
        key = "LeftArrow",
        mods = "LEADER",
        action = act.AdjustPaneSize({ "Left", 5 }),
    },
    {
        key = "DownArrow",
        mods = "LEADER",
        action = act.AdjustPaneSize({ "Down", 5 }),
    },
    {
        key = "UpArrow",
        mods = "LEADER",
        action = act.AdjustPaneSize({ "Up", 5 }),
    },
    {
        key = "RightArrow",
        mods = "LEADER",
        action = act.AdjustPaneSize({ "Right", 5 }),
    },
    {
        key = "z",
        mods = "LEADER",
        action = act.TogglePaneZoomState,
    },
    {
        key = "x",
        mods = "LEADER",
        action = act.CloseCurrentPane({ confirm = true }),
    },
    {
        key = "c",
        mods = "LEADER",
        action = act.SpawnTab("CurrentPaneDomain"),
    },
    {
        key = "n",
        mods = "LEADER",
        action = act.ActivateTabRelative(1),
    },
    {
        key = "p",
        mods = "LEADER",
        action = act.ActivateTabRelative(-1),
    },
    {
        key = "a",
        mods = "LEADER",
        action = act.SendKey({ key = "a", mods = "CTRL" }),
    },
}

for i = 1, 9 do
    table.insert(config.keys, {
        key = tostring(i),
        mods = "LEADER",
        action = act.ActivateTab(i - 1),
    })
end

return config
