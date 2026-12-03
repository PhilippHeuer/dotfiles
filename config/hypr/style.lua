---
-- common theme settings
--

-- cursor
hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("XCURSOR_SIZE", "20")
exec_always("hyprctl setcursor Bibata-Modern-Ice 20")
exec_always("gsettings set org.gnome.desktop.interface cursor-theme 'Bibata-Modern-Ice'")
exec_always("gsettings set org.gnome.desktop.interface cursor-size 20")

-- font
exec_always("gsettings set org.gnome.desktop.interface font-name 'Cantarell 10'")
exec_always("gsettings set org.gnome.desktop.interface document-font-name 'Cantarell 10'")
exec_always("gsettings set org.gnome.desktop.interface monospace-font-name 'CaskaydiaCove Nerd Font Mono 9'")
exec_always("gsettings set org.gnome.desktop.interface font-antialiasing 'rgba'")
exec_always("gsettings set org.gnome.desktop.interface font-hinting 'full'")

-- decorations
hl.config({
    decoration = {
        dim_special = 0.3,
        blur = {
            special = true,
        },
    },
})
