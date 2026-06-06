#!/bin/bash
playerctl -l 2>/dev/null | grep -x "spotify" && playerctl -p spotify play-pause
