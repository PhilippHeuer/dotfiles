---
-- theme: catppuccin mocha
--

exec_always("gsettings set org.gnome.desktop.interface icon-theme 'Tela-circle-dracula'")
exec_always("gsettings set org.gnome.desktop.interface gtk-theme 'Catppuccin-Mocha'")
exec_always("gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'")

local active = { colors = { "rgba(ca9ee6ff)", "rgba(f2d5cfff)" }, angle = 45 }
local inactive = { colors = { "rgba(b4befecc)", "rgba(6c7086cc)" }, angle = 45 }

hl.config({
    general = {
        gaps_in = 3,
        gaps_out = 8,
        border_size = 2,
        col = {
            active_border = active,
            inactive_border = inactive,
        },
        layout = "dwindle",
        resize_on_border = true,
    },

    group = {
        col = {
            border_active = active,
            border_inactive = inactive,
            border_locked_active = active,
            border_locked_inactive = inactive,
        },
    },

    decoration = {
        rounding = 10,
        blur = {
            enabled = true,
            size = 6,
            passes = 3,
            new_optimizations = true,
            ignore_opacity = true,
            xray = false,
        },
    },
})
