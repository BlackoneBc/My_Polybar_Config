#!/bin/bash
export XDG_RUNTIME_DIR="/run/user/1000"
if [ -f /tmp/pvol ] && [ $(( $(date +%s) - $(stat -c %Y /tmp/pvol) )) -lt 3 ]; then
    read VOL MUTED < /tmp/pvol
else
    DATA=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ 2>/dev/null)
    VOL=$(echo "$DATA" | awk '{printf "%d", $2*100}')
    MUTED=$(echo "$DATA" | grep -c "MUTED")
fi
[ -z "$VOL" ] && echo "󰕾 N/A" && exit 0
if [ "$MUTED" -gt 0 ]; then
    echo "%{F#f7768e}󰖁%{F-} Muted"
elif [ "$VOL" -le 33 ]; then
    echo "%{F#9ece6a}󰕿%{F-} ${VOL}%"
elif [ "$VOL" -le 66 ]; then
    echo "%{F#e0af68}󰖀%{F-} ${VOL}%"
else
    echo "%{F#f7768e}󰕾%{F-} ${VOL}%"
fi
