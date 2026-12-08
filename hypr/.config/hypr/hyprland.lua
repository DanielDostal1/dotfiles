-- Personal configuration migrated from hyprland.conf for Hyprland 0.57.
local secondaryMonitor = "eDP-1"
local terminal = "kitty"
local browser = "firefox"

hl.monitor({ output = secondaryMonitor, mode = "1920x1200", position = "0x0", scale = 1 })
hl.monitor({ output = "desc:AOC Q27G3XMN 1APS1JA001118", mode = "2560x1440@180", position = "1920x0", scale = 1, transform = 0 })
hl.monitor({ output = "desc:Microstep MSI G241 0x000010EB", mode = "1920x1080@144.01", position = "1920x0", scale = 1 })
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = 1 })

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

hl.config({
    general = {
        gaps_in = 0,
        gaps_out = 0,
        border_size = 1,
        col = { active_border = "rgb(999999)", inactive_border = "rgb(333333)" },
        layout = "dwindle",
    },
    decoration = { active_opacity = 1.0, inactive_opacity = 1.0 },
    misc = { middle_click_paste = false },
    render = { cm_auto_hdr = 0 },
    animations = { enabled = false },
    dwindle = { preserve_split = true },
    master = { new_status = "master" },
    input = {
        kb_layout = "us,sk(qwerty)",
        kb_options = "caps:escape,grp:win_space_toggle",
        follow_mouse = 1,
        sensitivity = 0,
        touchpad = { natural_scroll = true },
    },
})
hl.device({ name = "logitech-gaming-mouse-g502", sensitivity = -0.2 })

for i, workspace in ipairs({ "w[tv1]", "f[1]" }) do
    hl.workspace_rule({ workspace = workspace, gaps_out = 0, gaps_in = 0 })
    hl.window_rule({
        name = "no-gaps-" .. i,
        match = { float = false, workspace = workspace },
        border_size = 0,
        rounding = 0,
    })
end
-- Reuse rule sets across reconnects instead of accumulating duplicate rules.
local monitorWorkspaceRules = {}
local activeMainMonitor
local function assignMonitorWorkspaces()
    local mainMonitor
    for _, monitor in ipairs(hl.get_monitors()) do
        if monitor.enabled and not monitor.is_mirror then
            mainMonitor = mainMonitor or monitor.name
            if monitor.name ~= secondaryMonitor then
                mainMonitor = monitor.name
                break
            end
        end
    end
    if not mainMonitor or mainMonitor == activeMainMonitor then
        return
    end

    if activeMainMonitor then
        for _, rule in ipairs(monitorWorkspaceRules[activeMainMonitor]) do
            rule:set_enabled(false)
        end
    end
    if not monitorWorkspaceRules[mainMonitor] then
        local rules = {}
        for i = 1, 10 do
            rules[i] = hl.workspace_rule({
                workspace = tostring(i),
                monitor = i == 10 and secondaryMonitor or mainMonitor,
                default = i == 1 or (i == 10 and mainMonitor ~= secondaryMonitor),
                enabled = false,
            })
        end
        monitorWorkspaceRules[mainMonitor] = rules
    end
    for _, rule in ipairs(monitorWorkspaceRules[mainMonitor]) do
        rule:set_enabled(true)
    end
    activeMainMonitor = mainMonitor

    for _, workspace in ipairs(hl.get_workspaces()) do
        if workspace.id and workspace.id >= 1 and workspace.id <= 10 then
            local target = workspace.id == 10 and secondaryMonitor or mainMonitor
            if workspace.monitor and workspace.monitor.name ~= target then
                hl.dispatch(hl.dsp.workspace.move({ workspace = workspace.id, monitor = target }))
            end
        end
    end
end
-- layout_changed runs after monitor connection/disconnection and mode changes.
hl.on("monitor.layout_changed", assignMonitorWorkspaces)
hl.on("config.reloaded", assignMonitorWorkspaces)

-- Keybindings
hl.bind("XF86RFKill", hl.dsp.exec_cmd("playerctl play-pause"))
hl.bind("SUPER + Return", hl.dsp.exec_cmd(terminal))
hl.bind("SUPER + C", hl.dsp.window.close())
hl.bind("SUPER + CTRL + SHIFT + M", hl.dsp.exit())
hl.bind("SUPER + E", hl.dsp.exec_cmd("nautilus"))
hl.bind("SUPER + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + O", hl.dsp.exec_cmd("wofi --show drun"))
hl.bind("SUPER + P", hl.dsp.window.pseudo())
hl.bind("SUPER + F", hl.dsp.window.fullscreen())
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("hyprshot -m region -o ~/Pictures/Screenshots/"))
hl.bind("SUPER + CTRL + SHIFT + L", hl.dsp.exec_cmd("hyprlock"))

hl.bind("SUPER + H", hl.dsp.focus({ direction = "left" }))
hl.bind("SUPER + J", hl.dsp.focus({ direction = "down" }))
hl.bind("SUPER + K", hl.dsp.focus({ direction = "up" }))
hl.bind("SUPER + L", hl.dsp.focus({ direction = "right" }))

local workspaceKeys = { "J", "M", "comma", "period", "slash", "Z", "X", "C", "V", "F" }
for i, key in ipairs(workspaceKeys) do
    hl.bind("ALT + " .. key, hl.dsp.focus({ workspace = i }))
    hl.bind("ALT + SHIFT + " .. key, hl.dsp.window.move({ workspace = i, follow = true }))
end
hl.bind("SUPER + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })
hl.bind("SUPER + M", hl.dsp.workspace.move({ monitor = "+1" }))

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ +5%"))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pactl set-sink-volume @DEFAULT_SINK@ -5%"))
hl.bind("XF86AudioMute", hl.dsp.exec_cmd("pactl set-sink-mute @DEFAULT_SINK@ toggle"))
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd("pactl set-sink-mute @DEFAULT_SOURCE@ toggle"))
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl s 5%+"))
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 5%-"))
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("wayle media next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("wayle media play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("wayle media play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("wayle media previous"), { locked = true })
hl.bind("SUPER + SHIFT + Right", hl.dsp.exec_cmd("wayle media next"))
hl.bind("SUPER + SHIFT + Left", hl.dsp.exec_cmd("wayle media previous"))
hl.bind("SUPER + SHIFT + Up", hl.dsp.exec_cmd("wayle media play-pause"))

-- Run only on session startup, not on configuration reloads.
hl.on("hyprland.start", function()
    assignMonitorWorkspaces()
    hl.exec_cmd("sh $HOME/.config/wayle/panel.sh start")
    hl.exec_cmd("python3 $HOME/.config/wayle/prefer-external.py")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("hyprpaper")
    hl.dispatch(hl.dsp.exec_cmd(browser, { workspace = "1 silent" }))
    hl.dispatch(hl.dsp.focus({ workspace = 1 }))
    hl.dispatch(hl.dsp.exec_cmd(terminal, { workspace = "2 silent" }))
end)
