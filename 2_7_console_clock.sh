#!/usr/bin/env bash

if [ "$1" = "--help" ] || [ "$1" = "-h" ]; then
    echo "Usage: ./2_7_console_clock.sh [--utc] [-h]"
    echo "--utc: display UTC time"
    echo "-h/--help: shows help page"
    exit 0
fi

trap 'echo ""; echo "Clock stopped."; exit 0' INT

while true; do
    if [ "$1" = "--utc" ]; then
        printf "\r%s" "$(date -u +%H:%M:%S) UTC"
    else
        printf "\r%s" "$(date +%H:%M:%S)"
    fi
    sleep 1
done