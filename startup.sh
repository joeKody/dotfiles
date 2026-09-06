#!/bin/bash

get_random_item() {
        local -n arr=$1
        local idx=$(($RANDOM%${#arr[@]}))
        echo ${arr[$idx]}
}

# exec dex --autostart --environment i3
exec $HOME/.config/polybar/launch.sh & 
# Start XDG autostart .desktop files using dex. See also
# https://wiki.archlinux.org/index.php/XDG_Autostart

# The combination of xss-lock, nm-applet and pactl is a popular choice, so
# they are included here as an example. Modify as you see fit.

# xss-lock grabs a logind suspend inhibit lock and will use i3lock to lock the
# screen before suspend. Use loginctl lock-session to lock your screen.
# LOCK_BG_ARR=("fauux/sane_pls.gif" "fauux/STORM4.gif" "fauux/TranLAIN_WD.gif")
# LOCK_BG=$(get_random_item LOCK_BG_ARR)
LOCK_BG="fauux/sane_pls_full.png"
exec xss-lock --transfer-sleep-lock -- i3lock --nofork -k -f -e -c 000000 -i "$HOME/Downloads/pictures/$LOCK_BG" &

# NetworkManager is the most popular way to manage wireless networks on Linux,
# and nm-applet is a desktop environment-independent system tray GUI for it.
# and other shit
exec nm-applet & 
# exec blueman-applet & 
exec kdeconnect-indicator & 
exec redshift-gtk & 
exec xfsettingsd & 
exec birdtray &
# exec clipmenud &


# exec --no-startup-id xfsettingsd
# exec --no-startup-id feh --no-fehbg --bg-fill "$HOME/Downloads/pc98_anime_girl.png"
# exec feh --no-fehbg --bg-center "$HOME/Downloads/pictures/Sos-brigade.svg" &

# BlazBlue_Cross_Tag_Battle_Episode_RWBY_01.png
# 1381227385_3.gif
# laintrain.gif
BG_ARR=("fauux/REIN2.gif" "fauux/acid.gif" "fauux/hover.gif" "fauux/lainpattern.gif" "fauux/laintrain.gif" "fauux/lain_fish.gif")
BG=$(get_random_item BG_ARR)
exec feh --no-fehbg --bg-center "$HOME/Downloads/pictures/$BG"
exec picom --backend glx --daemon
