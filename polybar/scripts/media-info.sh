#!/bin/bash
PLAYER=$(~/.config/polybar/scripts/get-player.sh)
[ -z "$PLAYER" ] && echo "%{F#565f89}󰎇%{F-}  Spotify geschlossen" && exit 0
STATUS=$(playerctl -p "$PLAYER" status 2>/dev/null)
ARTIST=$(playerctl -p "$PLAYER" metadata artist 2>/dev/null | head -1)
TITLE=$(playerctl -p "$PLAYER" metadata title 2>/dev/null | head -1)
META="${ARTIST:+$ARTIST – }${TITLE:-Unbekannt}"
[ ${#META} -gt 50 ] && META="${META:0:47}..."
[ "$STATUS" = "Playing" ] && ICON="%{F#9ece6a}󰎆%{F-}" || ICON="%{F#565f89}󰎇%{F-}"
echo "$ICON  $META"
