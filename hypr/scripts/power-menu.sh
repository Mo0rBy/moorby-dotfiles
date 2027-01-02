#!/usr/bin/env bash
choice=$(printf '%s\n' \
    "󰌾  Lock" \
    "󰤄  Suspend" \
    "󰍃  Logout" \
    "󰜉  Reboot" \
    "󰐥  Shutdown" |
    rofi -dmenu -i -p "Power" -theme-str 'window { width: 300px; } listview { lines: 5; }')

case "$choice" in
    *Lock) loginctl lock-session ;;
    *Suspend) systemctl suspend ;;
    *Logout) command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()' ;;
    *Reboot) systemctl reboot ;;
    *Shutdown) systemctl poweroff ;;
esac
