#!/bin/bash
LIST=$(nmcli -t -f SSID,SIGNAL,SECURITY dev wifi list 2>/dev/null \
  | sort -t: -k2 -rn \
  | awk -F: 'length($1)>0 {printf "%-32s 󰤨 %3s%%  %s\n",$1,$2,$3}' | head -15)
CHOICE=$(echo "$LIST" | rofi -dmenu -i -p "󰤨  WLAN" \
         -theme ~/.config/rofi/tokyonight.rasi \
         -theme-str 'window{width:480px;}')
[ -z "$CHOICE" ] && exit 0
SSID=$(echo "$CHOICE" | awk '{print $1}')
nmcli dev wifi connect "$SSID" 2>/dev/null && exit 0
PASS=$(rofi -dmenu -p "󰌆  Passwort für $SSID" -password \
       -theme ~/.config/rofi/tokyonight.rasi \
       -theme-str 'window{width:360px;} listview{lines:0;}')
[ -z "$PASS" ] && exit 0
nmcli dev wifi connect "$SSID" password "$PASS"
