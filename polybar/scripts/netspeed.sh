#!/bin/bash
get_speed() {
    local IFACE=$1
    local rx1=$(awk -v i="$IFACE:" '$1==i{print $2}' /proc/net/dev)
    local tx1=$(awk -v i="$IFACE:" '$1==i{print $10}' /proc/net/dev)
    sleep 1
    local rx2=$(awk -v i="$IFACE:" '$1==i{print $2}' /proc/net/dev)
    local tx2=$(awk -v i="$IFACE:" '$1==i{print $10}' /proc/net/dev)
    RXM=$(awk "BEGIN{printf \"%.1f\", ($rx2-$rx1)*8/1000000}")
    TXM=$(awk "BEGIN{printf \"%.1f\", ($tx2-$tx1)*8/1000000}")
}

ETH=$(ip -o link show | awk -F': ' '{print $2}' | grep -E '^en' | head -1)
WIFI=$(ip -o link show | awk -F': ' '{print $2}' | grep -E '^wl' | head -1)
ETH_UP=$(cat /sys/class/net/${ETH}/operstate 2>/dev/null)
WIFI_UP=$(cat /sys/class/net/${WIFI}/operstate 2>/dev/null)

if [ "$ETH_UP" = "up" ]; then
    get_speed "$ETH"
    ICON="%{F#7aa2f7}󰈀%{F-}"
elif [ "$WIFI_UP" = "up" ]; then
    get_speed "$WIFI"
    ICON="%{F#7dcfff}󰤨%{F-}"
else
    echo "%{F#565f89}󰤭%{F-} Getrennt"
    exit 0
fi

echo "${ICON} ${RXM} Mbit/s %{F#9ece6a}󰁆%{F-} %{F#f7768e}󰁞%{F-} ${TXM} Mbit/s"
