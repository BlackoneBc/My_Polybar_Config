#!/bin/bash
SEL=$(printf "󰍁  Sperren\n󰍂  Abmelden\n󰑓  Neustart\n󰐥  Ausschalten" \
  | rofi -dmenu -p "󰐥  Power" \
         -theme ~/.config/rofi/tokyonight.rasi \
         -theme-str 'window{width:240px;} listview{lines:4;}' \
         -no-custom)
case "$SEL" in
  *Sperren)     loginctl lock-session ;;
  *Abmelden)    cinnamon-session-quit --logout --no-prompt ;;
  *Neustart)    systemctl reboot ;;
  *Ausschalten) systemctl poweroff ;;
esac
