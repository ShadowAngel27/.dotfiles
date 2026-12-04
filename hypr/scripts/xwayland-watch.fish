#!/usr/bin/env fish
# re-applies "Dell is primary" whenever a monitor is plugged in
set sock $XDG_RUNTIME_DIR/hypr/$HYPRLAND_INSTANCE_SIGNATURE/.socket2.sock
socat -u UNIX-CONNECT:$sock - | while read -l line
    string match -q 'monitoradded*' -- $line; or continue
    sleep 2
    ~/.config/hypr/scripts/xwayland-primary.fish
end
