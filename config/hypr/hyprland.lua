---
-- Hyprland Configuration (Lua, Hyprland >= 0.55; required since 0.57)
--
-- see https://wiki.hypr.land/configuring/
-- example config: https://github.com/hyprwm/Hyprland/blob/main/example/hyprland.lua
--
-- Files loaded via require() run in their own scope, an error in one of them does not stop the others.

-- keep an exit keybind here, in case one of the required files contains errors
hl.bind("SUPER + M", hl.dsp.exit())

---
-- helpers
--

-- run a command on startup and after every config reload (replaces hyprlang `exec =`)
function exec_always(cmd)
    hl.on("hyprland.start", function() hl.exec_cmd(cmd) end)
    hl.on("config.reloaded", function() hl.exec_cmd(cmd) end)
end

-- run a command once on startup (replaces hyprlang `exec-once =`)
function exec_once(cmd)
    hl.on("hyprland.start", function() hl.exec_cmd(cmd) end)
end

---
-- ecosystem / debug
--

hl.config({
    ecosystem = {
        no_update_news = true, -- disable automatic news popup on updates
        no_donation_nag = true, -- disable donation nag popup that shows up twice a year
    },
    debug = {
        disable_logs = false, -- enable debug logs
    },
})

---
-- monitors
--
-- see https://wiki.hypr.land/configuring/core/monitors/

hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = "1",
})

-- host specific display config (if present)
-- pcall(require, "/etc/hyprland-display")

---
-- environment
--

hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")
hl.env("QT_QPA_PLATFORM", "wayland")
hl.env("QT_QPA_PLATFORMTHEME", "qt5ct")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("MOZ_ENABLE_WAYLAND", "1")

-- run electron apps in native wayland
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")

---
-- on startup
--

exec_once("~/.local/scripts/filter-not-wsl.sh && ~/.config/hypr/scripts/resetxdgportal.sh") -- reset XDPH for screenshare
exec_once("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP") -- for XDPH
exec_once("dbus-update-activation-environment --systemd --all") -- for XDPH
exec_once("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP") -- for XDPH
exec_once("~/.local/scripts/filter-not-wsl.sh && nm-applet --indicator") -- systray app for Network/Wifi
exec_once("~/.local/scripts/filter-not-wsl.sh && blueman-applet") -- systray app for BT
exec_once("swaync") -- notification daemon

-- clipboard manager
exec_once("pkill wl-paste; pkill clipboard-sync")
exec_once("sleep 1 && wl-paste --type text --watch cliphist store") -- clipboard store text data
exec_once("sleep 1 && wl-paste --type image --watch cliphist store") -- clipboard store image data
exec_once("sleep 1 && clipboard-sync") -- sync clipboards (also shares clipboard with windows host in WSL)

-- ui
exec_once("~/.local/scripts/actions/wallpaper.sh restore") -- wallpaper daemon
exec_once("sleep 1 && ~/.local/scripts/waybar/waybar.sh loop") -- waybar (loop, restarting if crashed or monitor is turned off/on)

---
-- input
--
-- see https://wiki.hypr.land/configuring/core/config-options/#input

hl.config({
    input = {
        kb_layout = "de",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        kb_rules = "",

        follow_mouse = 1, -- change focus to window under cursor on mouse move
        sensitivity = 0, -- -1.0 - 1.0, 0 means no modification

        touchpad = {
            natural_scroll = false,
        },
    },
})

---
-- look and feel (theme files override colors / gaps)
--

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 20,
        border_size = 2,
        col = {
            active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
            inactive_border = "rgba(595959aa)",
        },
        layout = "dwindle",
        allow_tearing = false, -- see https://wiki.hypr.land/configuring/extra/tearing/ before turning this on
    },

    decoration = {
        rounding = 10,
        blur = {
            enabled = true,
            size = 3,
            passes = 1,
        },
    },
})

---
-- layouts
--

hl.config({
    dwindle = {
        preserve_split = true,
    },
})

---
-- misc
--

hl.config({
    misc = {
        -- disable default wallpaper (delegated to the wallpaper daemon)
        disable_hyprland_logo = true,
        force_default_wallpaper = 0,

        -- disable adaptive sync
        vrr = 0,
    },
})

---
-- modules
--

require("keybindings")
require("windowrules")
require("animations")
require("style")
require("nvidia")
require("themes.catppuccin-mocha")
