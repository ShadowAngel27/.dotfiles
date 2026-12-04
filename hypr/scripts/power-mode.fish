#!/usr/bin/env fish
# usage: power-mode.fish apply | plug | toggle | status | boot
set cfg ~/.config/hypr
set flag $cfg/eco-active
set override $cfg/power-override
set ac (cat /sys/class/power_supply/ACAD/online 2>/dev/null)

if test "$argv[1]" = status
    if test -f $flag
        if test -f $override
            echo '{"text":"[ECO]","tooltip":"Eco mode (manual). Click to switch to normal","class":"eco"}'
        else
            echo '{"text":"[ECO]","tooltip":"Eco mode (automatic, on battery). Click to switch to normal","class":"eco"}'
        end
    else
        if test -f $override
            echo '{"text":"[FULL]","tooltip":"Normal mode (manual). Click to switch to eco","class":"full"}'
        else
            echo '{"text":"[FULL]","tooltip":"Normal mode (automatic). Click to switch to eco","class":"full"}'
        end
    end
    exit 0
end

switch "$argv[1]"
    case boot
        rm -f $flag $override
    case plug
        rm -f $override
    case toggle
        if test -f $flag
            echo full > $override
        else
            echo eco > $override
        end
end

set want_eco 0
if test -f $override
    test (cat $override) = eco; and set want_eco 1
else if test "$ac" != 1
    set want_eco 1
end

set is_eco 0
test -f $flag; and set is_eco 1

if test "$argv[1]" != boot; and test $is_eco -eq $want_eco
    pkill -RTMIN+10 waybar
    exit 0
end

if test $want_eco -eq 1
    touch $flag
    powerprofilesctl set power-saver
    hyprctl eval 'hl.monitor({ output = "desc:AU Optronics 0xCDAB", mode = "2560x1600@60", position = "0x0", scale = 1.25 })' >/dev/null
    hyprctl eval 'hl.config({ animations = { enabled = false }, decoration = { blur = { enabled = false } } })' >/dev/null
    pkill -x hypridle
    setsid hypridle -c $cfg/hypridle-eco.conf >/dev/null 2>&1 &
    test "$argv[1]" != boot; and notify-send -t 2000 Power "Eco mode ON"
else
    rm -f $flag
    test "$argv[1]" != boot; and powerprofilesctl set balanced
    hyprctl eval 'hl.monitor({ output = "desc:AU Optronics 0xCDAB", mode = "2560x1600@165", position = "0x0", scale = 1.25 })' >/dev/null
    hyprctl eval 'hl.config({ animations = { enabled = true }, decoration = { blur = { enabled = true } } })' >/dev/null
    pkill -x hypridle
    setsid hypridle -c $cfg/hypridle.conf >/dev/null 2>&1 &
    test "$argv[1]" != boot; and notify-send -t 2000 Power "Normal mode"
end

~/.config/hypr/scripts/wallpaper.fish apply
pkill -RTMIN+10 waybar
