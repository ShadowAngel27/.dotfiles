#!/usr/bin/env fish
# makes the Dell the primary screen for XWayland (games read this)
set -q DISPLAY; or set -x DISPLAY :0
for i in (seq 20)
    set name (hyprctl monitors -j | jq -r '.[] | select(.description | startswith("Dell Inc. AW2726DM")) | .name')
    if test -n "$name"; and xrandr --output $name --primary >/dev/null 2>&1
        exit 0
    end
    sleep 1
end