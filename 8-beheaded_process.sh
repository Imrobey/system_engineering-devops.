#!/usr/bin/env bash
# This script kills the 7-highlander process using SIGKILL

pid=$(pgrep -f "7-highlander")
if [ -n "$pid" ]; then
    kill -9 "$pid"
fi