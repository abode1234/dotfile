-- #######################################################################################
-- Hyprland Configuration (Lua format — required by Hyprland 0.57+)
-- Ported from the legacy hyprland.conf. Hyprland 0.57 reads ONLY hyprland.lua.
-- Docs: https://wiki.hypr.land/configuring/
-- #######################################################################################

-- #######################################################################################
-- MONITORS
-- #######################################################################################
hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = 1,
})

-- #######################################################################################
-- PROGRAMS
-- #######################################################################################
local terminal    = "ghostty"
local fileManager = "thunar"
local menu        = "rofi -show drun"

-- #######################################################################################
-- AUTOSTART (exec-once)
-- #######################################################################################
hl.on("hyprland.start", function()
    hl.exec_cmd("waybar")
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("nm-sidebar --background")                 -- Network management sidebar
    hl.exec_cmd("wl-paste --type text --watch cliphist store")  -- Stores text history
    hl.exec_cmd("wl-paste --type image --watch cliphist store") -- Stores image history
    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("gnome-keyring-daemon --start --components=secrets")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'")
end)

-- #######################################################################################
-- ENVIRONMENT VARIABLES
-- #######################################################################################
hl.env("XCURSOR_SIZE", "24")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
hl.env("GTK_THEME", "Adwaita-dark")
hl.env("QT_STYLE_OVERRIDE", "adwaita-dark")
hl.env("COLORSCHEME", "dark")

-- #######################################################################################
-- LOOK & FEEL
-- #######################################################################################
hl.config({
    general = {
        gaps_in     = 5,
        gaps_out    = 20,
        border_size = 2,
        col = {
            active_border   = { colors = { "rgba(56949fee)", "rgba(907aa9ee)" }, angle = 45 },
            inactive_border = "rgba(f2e9e1ee)",
        },
        layout = "dwindle",
    },

    decoration = {
        rounding = 10,
        blur = {
            enabled = true,
            size    = 3,
            passes  = 1,
        },
        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = 0xee1a1a1a, -- rgba(1a1a1aee)
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true,
    },

    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
    },

    input = {
        kb_layout    = "us,ara",
        kb_options   = "grp:win_space_toggle",
        follow_mouse = 1,
        sensitivity  = 0,
        touchpad = {
            natural_scroll = false,
        },
    },
})

-- Animation curves & leaves (ported from the old bezier/animation lines)
hl.curve("myBezier", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })
hl.animation({ leaf = "windows",    enabled = true, speed = 7,  bezier = "myBezier" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 7,  bezier = "default", style = "popin 80%" })
hl.animation({ leaf = "border",     enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "fade",       enabled = true, speed = 7,  bezier = "default" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 6,  bezier = "default" })

-- #######################################################################################
-- KEYBINDINGS
-- #######################################################################################
local mainMod = "SUPER"

-- Launch Apps
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + E",      hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + D",      hl.dsp.exec_cmd(menu))

-- Open URLs as apps
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd([[brave --app="https://supercell.ejaferp.com/web#menu_id=314&cids=1&action=444&active_id=57&model=helpdesk.ticket&view_type=kanban"]]))
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd("brave --app=https://outlook.office.com/mail/"))

-- Screen brightness controls
hl.bind(mainMod .. " + F2", hl.dsp.exec_cmd("brightnessctl set +5%"), { repeating = true })
hl.bind(mainMod .. " + F3", hl.dsp.exec_cmd("brightnessctl set -5%"), { repeating = true })

-- Close window
hl.bind(mainMod .. " + Q", hl.dsp.window.close())

-- Focus windows (h, j, k, l)
hl.bind(mainMod .. " + h", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + j", hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + k", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + l", hl.dsp.focus({ direction = "right" }))

-- Move windows (h, j, k, l)
hl.bind(mainMod .. " + SHIFT + h", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + j", hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + k", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + l", hl.dsp.window.move({ direction = "right" }))

-- Focus another monitor
hl.bind("ALT + 1", hl.dsp.focus({ monitor = "l" }))
hl.bind("ALT + 2", hl.dsp.focus({ monitor = "r" }))

-- Promote window to master (master layout only)
hl.bind(mainMod .. " + SHIFT + RETURN", hl.dsp.layout("swapwithmaster"))

-- Switch workspaces (1-10; key 0 maps to workspace 10)
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
end

-- Move active window to a workspace (1-8)
for i = 1, 8 do
    hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

-- Resize windows (- and =)
hl.bind(mainMod .. " + EQUAL",         hl.dsp.window.resize({ x = 20,  y = 0 }),  { repeating = true })
hl.bind(mainMod .. " + MINUS",         hl.dsp.window.resize({ x = -20, y = 0 }),  { repeating = true })
hl.bind(mainMod .. " + SHIFT + EQUAL", hl.dsp.window.resize({ x = 0,   y = 20 }), { repeating = true })
hl.bind(mainMod .. " + SHIFT + MINUS", hl.dsp.window.resize({ x = 0,   y = -20 }),{ repeating = true })

-- Fullscreen
hl.bind("ALT + SHIFT + F",      hl.dsp.window.fullscreen({ mode = "maximized",  action = "toggle" }))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))

-- Flip layout (toggle split direction in dwindle)
hl.bind(mainMod .. " + Y", hl.dsp.layout("togglesplit"))

-- Wallpaper picker
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd("~/.config/hypr/wallpaper-picker.sh"))

-- Power button -> lock screen
hl.bind("XF86PowerOff", hl.dsp.exec_cmd("hyprlock"), { locked = true })

-- Power menu
hl.bind(mainMod .. " + P", hl.dsp.exec_cmd("~/.config/hypr/power-menu.sh"))

-- Reload Waybar
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("killall -SIGUSR2 waybar"))

-- Exit Hyprland
hl.bind(mainMod .. " + M", hl.dsp.exit())

-- Screenshots (save to file and copy to clipboard)
hl.bind("ALT + TAB",        hl.dsp.exec_cmd("grim ~/Pictures/screenshot-$(date +%Y%m%d-%H%M%S).png && wl-copy < ~/Pictures/screenshot-$(date +%Y%m%d-%H%M%S).png"))
hl.bind("ALT + SHIFT + TAB", hl.dsp.exec_cmd([[grim -g "$(slurp)" ~/Pictures/screenshot-$(date +%Y%m%d-%H%M%S).png && wl-copy < ~/Pictures/screenshot-$(date +%Y%m%d-%H%M%S).png]]))
hl.bind("ALT + CTRL + TAB",  hl.dsp.exec_cmd([==[grim -g "$(hyprctl activewindow -j | jq -r '"\(.at[0]),\(.at[1]) \(.size[0])x\(.size[1])"')" ~/Pictures/screenshot-$(date +%Y%m%d-%H%M%S).png && wl-copy < ~/Pictures/screenshot-$(date +%Y%m%d-%H%M%S).png]==]))

-- Clipboard history
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("cliphist list | rofi -dmenu | cliphist decode | wl-copy"))

-- Move/resize windows with mainMod + mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })
