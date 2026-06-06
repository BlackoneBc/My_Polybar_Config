#!/bin/bash
PLAYER=$(playerctl -l 2>/dev/null | grep -x "spotify")
[ -z "$PLAYER" ] && echo "%{F#565f89}󰐊%{F-}" && exit 0
STATUS=$(playerctl -p spotify status 2>/dev/null)
[ "$STATUS" = "Playing" ] && echo "%{F#9ece6a}󰏤%{F-}" || echo "%{F#9ece6a}󰐊%{F-}"
