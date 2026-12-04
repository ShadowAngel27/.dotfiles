local function start_wallpaper()
    local home = os.getenv("HOME")
    local img = home .. "/Pictures/Wallpapers/wallpaper.jpg"
    local f = io.open(home .. "/.config/hypr/current-wallpaper", "r")
    if f then
        local line = f:read("*l")
        f:close()
        if line and line ~= "" then img = line end
    end

    local configFile = io.open(home .. "/.config/hypr/hyprpaper.conf", "w")
    if configFile then
        configFile:write("wallpaper {\n")
        configFile:write("    monitor =\n")
        configFile:write("    path = " .. img .. "\n")
        configFile:write("    fit_mode = cover\n")
        configFile:write("}\n")
        configFile:write("splash = false\n")
        configFile:write("ipc = true\n")
        configFile:close()
    end
    hl.exec_cmd("sleep 2 && hyprpaper &")
    -- applies saved mode (static or animated) once hyprpaper is up
    hl.exec_cmd(home .. "/.config/hypr/scripts/wallpaper.fish apply")
end

hl.on("hyprland.start", function()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("systemctl --user start graphical-session.target")

    hl.exec_cmd("hypridle &")
    hl.exec_cmd("/usr/lib/hyprpolkitagent/hyprpolkitagent &")
    hl.exec_cmd("swaync &")
    hl.exec_cmd("swayosd-server -s ~/.config/swayosd/style.css --config ~/.config/swayosd/config.toml &")

    -- Keyboard RGB
    hl.exec_cmd("sh -c \"echo '1b003a,1b003a,1b003a,1b003a,100' | sudo tee /sys/devices/platform/acer-wmi/four_zoned_kb/per_zone_mode\"")
    start_wallpaper()
    hl.exec_cmd("~/.config/hypr/scripts/power-mode.fish boot")
    hl.exec_cmd("~/.config/hypr/scripts/power-watch.fish &")
    hl.exec_cmd("~/.config/hypr/scripts/xwayland-primary.fish &")
    hl.exec_cmd("~/.config/hypr/scripts/xwayland-watch.fish &")

    hl.exec_cmd("waybar &")
    hl.exec_cmd("wl-paste --type text  --watch cliphist store &")
    hl.exec_cmd("wl-paste --type image --watch cliphist store &")
    hl.exec_cmd("nm-applet &")
    hl.exec_cmd("udiskie &")
    hl.exec_cmd("hyprctl setcursor capitaine-cursors 24")
end)