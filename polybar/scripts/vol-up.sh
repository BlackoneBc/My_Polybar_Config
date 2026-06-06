#!/bin/bash
export XDG_RUNTIME_DIR="/run/user/1000"
wpctl set-volume @DEFAULT_AUDIO_SINK@ 2%+ --limit 1.0
DATA=$(wpctl get-volume @DEFAULT_AUDIO_SINK@)
VOL=$(echo "$DATA" | awk '{printf "%d", $2*100}')
MUTED=$(echo "$DATA" | grep -c "MUTED")
echo "$VOL $MUTED" > /tmp/pvol
