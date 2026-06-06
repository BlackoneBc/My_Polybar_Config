#!/bin/bash
GPU=$(cat /sys/class/drm/card*/device/gpu_busy_percent 2>/dev/null | head -1)
[ -z "$GPU" ] && echo "%{F#ff9e64}󰘚%{F-} GPU N/A" && exit 0
HWMON=$(grep -l amdgpu /sys/class/hwmon/hwmon*/name 2>/dev/null | head -1 | xargs dirname)
TEMP=$(cat "${HWMON}/temp1_input" 2>/dev/null | awk '{printf "%d", $1/1000}')
if [ -n "$TEMP" ]; then
    if [ "$TEMP" -ge 85 ]; then COL="#f7768e"
    elif [ "$TEMP" -ge 70 ]; then COL="#ff9e64"
    else COL="#9ece6a"; fi
    echo "%{F#ff9e64}󰘚%{F-} GPU ${GPU}% ${TEMP}°C"
else
    echo "%{F#ff9e64}󰘚%{F-} GPU ${GPU}%"
fi
