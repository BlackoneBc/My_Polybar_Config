#!/bin/bash
USAGE=$(grep -m1 'cpu ' /proc/stat | awk '{u=$2+$4; t=$2+$3+$4+$5; print int(u*100/t)}')
TEMP=$(sensors 2>/dev/null | grep -E 'Tctl|Tdie|Package' | head -1 | grep -oP '\+\K[0-9]+')
if [ -n "$TEMP" ]; then
    if [ "$TEMP" -ge 85 ]; then COL="#f7768e"
    elif [ "$TEMP" -ge 70 ]; then COL="#ff9e64"
    else COL="#9ece6a"; fi
    echo "%{F#f7768e}󰍛%{F-} CPU ${USAGE}% ${TEMP}°C"
else
    echo "%{F#f7768e}󰍛%{F-} CPU ${USAGE}%"
fi
