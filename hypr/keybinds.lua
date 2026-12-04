-- ── Apps ─────────────────────────────────────────────────────────────────────
hl.bind("SUPER + SPACE", hl.dsp.exec_cmd("rofi -show drun -modi drun -theme ~/.config/rofi/spotlight-amd.rasi"))
hl.bind("SUPER + Q", hl.dsp.exec_cmd("alacritty"))
hl.bind("SUPER + B",         hl.dsp.exec_cmd("firefox"))
hl.bind("SUPER + E",         hl.dsp.exec_cmd("thunar"))
hl.bind("SUPER + SHIFT + E", hl.dsp.exec_cmd("alacritty -e yazi"))
hl.bind("SUPER + D", hl.dsp.exec_cmd("vesktop"))
hl.bind("SUPER + SHIFT + W", hl.dsp.exec_cmd("~/.config/hypr/scripts/wallpaper.fish next"))
hl.bind("SUPER + G", hl.dsp.exec_cmd("prime-run steam steam://rungameid/404790"))
hl.bind("SUPER + V", hl.dsp.exec_cmd("bash -c 'cliphist list | rofi -dmenu -display-columns 2 -theme ~/.config/rofi/cliphist.rasi | cliphist decode | wl-copy'"))

-- ── Screenshots ───────────────────────────────────────────────────────────────
hl.bind("INSERT", hl.dsp.exec_cmd("/home/shadow_angel/.local/bin/hyprsnap"))

-- ── Window Actions ────────────────────────────────────────────────────────────
hl.bind("SUPER + C",         hl.dsp.window.close())
hl.bind("SUPER + F",         hl.dsp.window.fullscreen())
hl.bind("SUPER + X",         function() hl.dispatch(hl.dsp.window.float({ action = "toggle" })) end)
hl.bind("SUPER + P",         hl.dsp.window.pseudo())
hl.bind("SUPER + J",         hl.dsp.layout("togglesplit"))

-- ── System ────────────────────────────────────────────────────────────────────
hl.bind("SUPER + ESCAPE",    hl.dsp.exec_cmd("hyprlock"))
hl.bind("SUPER + M", hl.dsp.exec_cmd("~/.config/waybar/scripts/power-menu.sh"))

-- ── Focus Navigation ──────────────────────────────────────────────────────────
hl.bind("SUPER + left",      hl.dsp.focus({ direction = "left"  }))
hl.bind("SUPER + right",     hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + up",        hl.dsp.focus({ direction = "up"    }))
hl.bind("SUPER + down",      hl.dsp.focus({ direction = "down"  }))
hl.bind("ALT + TAB", function()
    hl.dispatch(hl.dsp.window.cycle_next())
    hl.dispatch(hl.dsp.window.bring_to_top())
    local w = hl.get_active_window()
    if w ~= nil then
        hl.dispatch(hl.dsp.cursor.move({
            x = w.at.x + w.size.x / 2,
            y = w.at.y + w.size.y / 2,
        }))
    end
end)
hl.bind("ALT + SHIFT + TAB", function()
    hl.dispatch(hl.dsp.window.cycle_next({ prev = true }))
    hl.dispatch(hl.dsp.window.bring_to_top())
    local w = hl.get_active_window()
    if w ~= nil then
        hl.dispatch(hl.dsp.cursor.move({
            x = w.at.x + w.size.x / 2,
            y = w.at.y + w.size.y / 2,
        }))
    end
end)

-- ── Workspaces ────────────────────────────────────────────────────────────────
for i = 1, 10 do
    local key = i % 10
    hl.bind("SUPER + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind("SUPER + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

hl.bind("SUPER + S",          hl.dsp.workspace.toggle_special("magic"))
hl.bind("SUPER + SHIFT + S",  hl.dsp.window.move({ workspace = "special:magic" }))

-- ── Mouse ─────────────────────────────────────────────────────────────────────
hl.bind("SUPER + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind("SUPER + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))
hl.bind("SUPER + mouse:272",  hl.dsp.window.drag(),   { mouse = true })
hl.bind("SUPER + mouse:273",  hl.dsp.window.resize(), { mouse = true })

-- ── Multimedia ────────────────────────────────────────────────────────────────
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("swayosd-client --output-volume +1"),  { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("swayosd-client --output-volume -1"),  { locked = true, repeating = true })
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("swayosd-client --output-volume mute-toggle"), { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("~/.local/bin/mic-mute-toggle.sh"), { locked = true, repeating = true })
hl.bind("XF86Launch6",           hl.dsp.exec_cmd("~/.local/bin/mic-mute-toggle.sh"), { locked = true, repeating = true })
hl.bind("SHIFT + XF86AudioLowerVolume", hl.dsp.exec_cmd("~/.local/bin/mic-vol-down.sh"), { locked = true, repeating = true })
hl.bind("SHIFT + XF86AudioRaiseVolume", hl.dsp.exec_cmd("~/.local/bin/mic-vol-up.sh"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("swayosd-client --brightness +1"),  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("swayosd-client --brightness -1"),  { locked = true, repeating = true })
hl.bind("F11",                   hl.dsp.exec_cmd("swayosd-client --brightness -1"),  { locked = true, repeating = true })
hl.bind("F12",                   hl.dsp.exec_cmd("swayosd-client --brightness +1"),  { locked = true, repeating = true })
hl.bind("XF86AudioPlay",        hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioNext",        hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPrev",        hl.dsp.exec_cmd("playerctl previous"),   { locked = true })
hl.bind("XF86AudioStop",        hl.dsp.exec_cmd("playerctl stop"),       { locked = true })hl.bind("SUPER + CTRL + SHIFT + W", hl.dsp.exec_cmd("~/.config/hypr/scripts/wallpaper.fish toggle"))
hl.bind("SUPER + ALT + SPACE", hl.dsp.exec_cmd("env __NV_PRIME_RENDER_OFFLOAD=1 __VK_LAYER_NV_optimus=NVIDIA_only __GLX_VENDOR_LIBRARY_NAME=nvidia rofi -show drun -modi drun -theme ~/.config/rofi/spotlight-nvidia.rasi"))
