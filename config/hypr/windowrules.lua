---
-- window, workspace and layer rules
--
-- see https://wiki.hypr.land/configuring/core/rules/
-- rules are evaluated top to bottom, the last match wins

-- applies `effects` to every window whose class matches one of `classes` (exact match)
local function by_class(classes, effects)
    effects.match = { class = "^(" .. table.concat(classes, "|") .. ")$" }
    hl.window_rule(effects)
end

-- applies `effects` to every window whose title matches one of `titles` (exact match)
local function by_title(titles, effects)
    effects.match = { title = "^(" .. table.concat(titles, "|") .. ")$" }
    hl.window_rule(effects)
end

---
-- opacity
--

-- terminals
by_class({ "alacritty", "foot", "kitty" }, { opacity = "0.85 0.85" })

-- browsers
by_class({ "firefox", "librewolf", "Brave-browser" }, { opacity = "0.90 0.90" })

-- steam
by_class({ "Steam", "steam", "steamwebhelper" }, { opacity = "0.80 0.80" })

-- other
by_class({ "ProtonVPN", "waypaper", "com.github.rafostar.Clapper" }, { opacity = "0.90 0.90" })
by_title({ "fzf_popup" }, { opacity = "0.90 0.90" })
by_title({ "KeePassXC" }, { opacity = "0.80 0.80" })
by_class({
    "Spotify",
    "Code",
    "code-url-handler",
    "org.kde.dolphin",
    "org.kde.ark",
    "nwg-look",
    "qt5ct",
    "com.github.tchx84.Flatseal", -- Flatseal-Gtk
    "hu.kramo.Cartridges", -- Cartridges-Gtk
    "com.obsproject.Studio", -- Obs-Qt
    "gnome-boxes", -- Boxes-Gtk
    "discord", -- Discord-Electron
    "WebCord", -- WebCord-Electron
    "app.drey.Warp", -- Warp-Gtk
    "net.davidotek.pupgui2", -- ProtonUp-Qt
    "yad", -- Protontricks-Gtk
    "Signal", -- Signal-Gtk
    "io.gitlab.theevilskeleton.Upscaler", -- Upscaler-Gtk
}, { opacity = "0.80 0.80" })
by_class({
    "pavucontrol",
    "blueman-manager",
    "nm-applet",
    "nm-connection-editor",
    "org.kde.polkit-kde-authentication-agent-1",
}, { opacity = "0.80 0.70" })

---
-- floating
--

-- fzf popup (project, ssh, theme, etc fuzzy finder)
by_title({ "fzf_popup", "KeePassXC" }, { float = true })

by_class({
    "ProtonVPN",
    "qt5ct",
    "nwg-look",
    "org.kde.ark",
    "Signal", -- Signal-Gtk
    "com.github.rafostar.Clapper", -- Clapper-Gtk
    "app.drey.Warp", -- Warp-Gtk
    "net.davidotek.pupgui2", -- ProtonUp-Qt
    "yad", -- Protontricks-Gtk
    "eog", -- Imageviewer-Gtk
    "io.gitlab.theevilskeleton.Upscaler", -- Upscaler-Gtk
    "pavucontrol",
    "blueman-manager",
    "nm-applet",
    "nm-connection-editor",
    "org.kde.polkit-kde-authentication-agent-1",
}, { float = true })

-- waypaper
by_class({ "waypaper" }, { float = true, size = { "monitor_w * 0.5", "monitor_h * 0.5" } })

-- rofi launcher
by_class({ "Rofi" }, { float = true, no_anim = true })

---
-- games
--

hl.window_rule({
    name = "steam-games",
    match = { class = "^steam_app_[0-9]+$" },
    fullscreen = true,
    monitor = "1",
    workspace = "10",
})
hl.workspace_rule({ workspace = "10", no_border = true, no_rounding = true })

---
-- layers
--

hl.layer_rule({ match = { namespace = "waybar" }, blur = true })
