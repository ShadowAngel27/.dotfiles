#!/usr/bin/env fish
stdbuf -oL udevadm monitor --udev --subsystem-match=power_supply | while read -l line
    string match -q '*ACAD*' -- $line; or continue
    sleep 1
    ~/.config/hypr/scripts/power-mode.fish apply
end
