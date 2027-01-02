-- Programs (globals, used by keybinds.lua)

PROGRAMS = {
    menu               = "rofi -show drun",
    powerMenu          = CONFIG_DIR .. "/scripts/power-menu.sh",
    statusBar          = "waybar",
    notificationCenter = "swaync",
    fileManager        = "dolphin",
    wallpaperManager   = "hyprpaper",
    idleManager        = "hypridle",
    terminal           = "wezterm",
    passwordManager    = "1password",
    webBrowser         = "zen-browser",
}

-- Auto-start (replaces exec-once)

hl.on("hyprland.start", function()
    local p = PROGRAMS
    hl.exec_cmd(CONFIG_DIR .. "/scripts/monitor-layout.sh")
    hl.exec_cmd(p.statusBar)
    hl.exec_cmd(p.notificationCenter)
    hl.exec_cmd(p.passwordManager .. " --silent")
    hl.exec_cmd(p.wallpaperManager)
    hl.exec_cmd(p.idleManager)
end)
