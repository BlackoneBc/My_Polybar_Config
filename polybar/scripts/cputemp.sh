#!/bin/bash
TEMP=$(sensors 2>/dev/null | grep -E 'Tctl|Tdie|Package' | head -1 | grep -oP '\+\K[0-9]+')
[ -z "$TEMP" ] && echo "%{F#e0af68}󰘚%{F-} N/A" && exit 0
if [ "$TEMP" -ge 85 ]; then COL="#f7768e"
elif [ "$TEMP" -ge 70 ]; then COL="#ff9e64"
else COL="#9ece6a"; fi
echo "%{F${COL}}󰘚%{F-} ${TEMP}°C"
