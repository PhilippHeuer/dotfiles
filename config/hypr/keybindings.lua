---
-- key bindings
--
-- see https://wiki.hypr.land/configuring/core/binds/ and https://wiki.hypr.land/configuring/core/dispatchers/
-- most binds call hotkey.sh, which dispatches per WM (keep behavior there, not here)

-- local mainMod = "SUPER" -- windows key
local mainMod = "ALT" -- alt key (not ideal, but keeps the setup consistent with wsl)

local function hotkey(combo)
    return hl.dsp.exec_cmd('~/.local/scripts/actions/hotkey.sh "' .. combo .. '"')
end

-- control
hl.bind(mainMod .. " + L", hotkey("mod+l"))
hl.bind("CTRL + " .. mainMod .. " + L", hotkey("ctrl+mod+l"))

-- open terminal
hl.bind(mainMod .. " + Return", hotkey("mod+return"))

-- launcher
hl.bind(mainMod .. " + Space", hotkey("mod+space"))
hl.bind(mainMod .. " + M", hotkey("mod+m"))
hl.bind("F1", hotkey("f1"))
hl.bind("F2", hotkey("f2"))
hl.bind("F3", hotkey("f3"))
hl.bind("F4", hotkey("f4"))
hl.bind("F12", hotkey("f12"))

-- git
hl.bind(mainMod .. " + G", hotkey("mod+g"))

-- browser
hl.bind(mainMod .. " + W", hotkey("mod+w"))

-- file explorer
hl.bind(mainMod .. " + E", hotkey("mod+e"))

-- close focused window
hl.bind(mainMod .. " + Q", hl.dsp.window.close())

---
-- layout
--

hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle

-- move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up", hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down", hl.dsp.focus({ direction = "down" }))

-- switch workspaces with mainMod + [0-9], move active window with mainMod + SHIFT + [0-9]
for i = 1, 10 do
    local key = i % 10 -- workspace 10 is on key 0
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = tostring(i) }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = tostring(i) }))
end

-- special workspace (scratchpad)
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

-- move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

---
-- media keys
--

-- audio
local volume = "~/.local/scripts/volumecontrol.sh"
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(volume .. " -o m"), { locked = true }) -- toggle audio mute
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd(volume .. " -i m"), { locked = true }) -- toggle microphone mute
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(volume .. " -o d"), { locked = true, repeating = true }) -- decrease volume
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(volume .. " -o i"), { locked = true, repeating = true }) -- increase volume
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

-- brightness
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl set 5%-"), { locked = true, repeating = true })

-- lock screen on lid close
-- hl.bind("switch:on:Lid Switch", hl.dsp.exec_cmd("swaylock && systemctl suspend"), { locked = true })
