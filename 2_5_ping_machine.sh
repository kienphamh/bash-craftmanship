#!/usr/bin/env bash

if [ "$1" = "--help" ] || [ "$1" = "-h" ]; then
    echo "Usage: ./2_5_ping_machine.sh [-h]"
    echo "-h/--help: shows help page"
    echo " Ctrl+C: stop the ping machine"
    exit 0
fi

trap 'echo ""; echo "Ping machine stopped."; exit 0' INT

while true; do
    printf "\rping"
    sleep 1
done