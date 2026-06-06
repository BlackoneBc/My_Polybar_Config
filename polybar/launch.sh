#!/bin/bash
killall -q polybar
while pgrep -u "$UID" -x polybar > /dev/null; do sleep 0.3; done
polybar main 2>&1 | tee -a /tmp/polybar.log &
disown
