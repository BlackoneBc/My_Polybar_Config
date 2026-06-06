#!/bin/bash
export XDG_RUNTIME_DIR="/run/user/1000"
wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
rm -f /tmp/pvol
