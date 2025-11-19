#!/bin/bash
dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP=wlroots

# Interface
killall -q waybar swaybg swaync
waybar -c ~/.config/waybar/config.jsonc -s ~/.config/waybar/style.css >/dev/null 2>&1 &
swaybg -i ~/.cache/current_wallpaper >/dev/null 2>&1 &
swaync &

# Adaprive refresh rate (60Hz on battery and 120Hz on AC)
pkill -f AdaptiveRefresh.sh
~/.config/mango/scripts/AdaptiveRefresh.sh &

# Clipboard
killall -q wl-paste
wl-paste --watch cliphist store &

# Portals
killall -q xdg-desktop-portal-wlr
killall -q xdg-desktop-portal

/usr/lib/xdg-desktop-portal-wlr &
sleep 1
/usr/lib/xdg-desktop-portal &
sleep 1
/usr/lib/xfce-polkit/xfce-polkit &

# Power supply | suspension
killall -q swayidle
killall -q sway-audio-idle-inhibit

sway-audio-idle-inhibit &
swayidle -w \
    timeout 120  "brightnessctl -s; brightnessctl set 10%" \
    resume       "brightnessctl -r" \
    timeout 300  "wlr-dpms off" \
    resume       "wlr-dpms on" \
    timeout 500  "hyprlock -c ~/.config/mango/hyprlock.conf" \
    resume       "wlr-dpms on" \
    timeout 900  "wlr-dpms on; brightnessctl -r; systemctl suspend" &
