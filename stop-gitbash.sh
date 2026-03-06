#!/bin/bash

# Stop social-auto-upload Servers

if [ -f .server_pids ]; then
    PIDS=$(cat .server_pids)
    echo "Stopping servers with PIDs: $PIDS"
    kill $PIDS 2>/dev/null
    rm .server_pids
    echo "Servers stopped."
else
    echo "No .server_pids file found."
    echo "You may need to kill processes manually:"
    echo "  ps | grep -E 'python|npm'"
fi
