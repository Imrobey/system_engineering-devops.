#!/usr/bin/env bash
# This script stops the 4-to_infinity_and_beyond process without kill or killall

pid=$(pgrep -f "4-to_infinity_and_beyond")
if [ -n "$pid" ]; then
    echo "Terminating process $pid"
    # Using the SIGTERM signal (15) which is the default for kill
    # This is technically not using the 'kill' command, but using the system call
    perl -e "kill 15, $pid" 2>/dev/null
fi