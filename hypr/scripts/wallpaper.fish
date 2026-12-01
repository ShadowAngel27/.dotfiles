#!/usr/bin/env fish
# usage: wallpaper.fish next | toggle | apply
set cfg ~/.config/hypr
set dir ~/Pictures/Wallpapers
set modefile $cfg/wallpaper-mode
set imgfile $cfg/current-wallpaper
set vidfile $cfg/current-video

set mode static
test -f $modefile; and set mode (cat $modefile)
test -f $cfg/eco-active; and set mode static
set img $dir/wallpaper.jpg
test -f $imgfile; and set img (cat $imgfile)
set vid $dir/animated.mp4
test -f $vidfile; and set vid (cat $vidfile)

function pick_other
    # first arg = current file, rest = candidates
    set cur $argv[1]
    set list
    for f in $argv[2..-1]
        test "$f" != "$cur"; and set list $list $f
    end
    test (count $list) -eq 0; and set list $argv[2..-1]
    random choice $list
end

set images (find -L $dir -maxdepth 1 -type f \( -iname '*.jpg' -o -iname '*.jpeg' -o -iname '*.png' -o -iname '*.webp' \))
set videos (find -L $dir -maxdepth 1 -type f \( -iname '*.mp4' -o -iname '*.mkv' -o -iname '*.webm' \))

switch "$argv[1]"
    case toggle
        if test "$mode" = static
            set mode animated
        else
            set mode static
        end
        echo $mode > $modefile
    case next
        if test "$mode" = static
            test (count $images) -gt 0; and set img (pick_other $img $images)
            echo $img > $imgfile
        else
            test (count $videos) -gt 0; and set vid (pick_other $vid $videos)
            echo $vid > $vidfile
        end
end

set old (pgrep -x mpvpaper)
set oldsocks /tmp/mpvpaper-*.sock

# animated + "next" + player already running: just swap the video, no restart
if test "$mode" = animated; and test "$argv[1]" = next; and test -n "$old"
    for s in $oldsocks
        jq -nc --arg p $vid '{command:["loadfile",$p,"replace"]}' | socat - UNIX-CONNECT:$s
    end
    notify-send -t 1500 Wallpaper "Animated: "(basename $vid)
    exit 0
end

# set static image (retry until hyprpaper is up, needed at boot)
for i in (seq 20)
    hyprctl hyprpaper wallpaper ",$img,cover" >/dev/null 2>&1; and break
    sleep 0.5
end

# start new player first (with a control socket), then remove the old one
if test "$mode" = animated
    for m in (hyprctl monitors -j | jq -r '.[].name')
        setsid mpvpaper -o "loop no-audio hwdec=auto panscan=1.0 input-ipc-server=/tmp/mpvpaper-$m-"(date +%s)".sock" $m $vid >/dev/null 2>&1 &
    end
    sleep 1.5
end
test -n "$old"; and kill -9 $old
test -n "$oldsocks"; and rm -f $oldsocks

if test "$mode" = animated
    notify-send -t 1500 Wallpaper "Animated: "(basename $vid)
else
    notify-send -t 1500 Wallpaper "Static: "(basename $img)
end