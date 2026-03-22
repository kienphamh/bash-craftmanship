#!/usr/bin/env bash

if [ "$1" = "--help" ] || [ "$1" = "-h" ]; then
    echo "Run: ./2_3_who_where.sh [--verbose] [-h]"
    echo "--verbose: print with labels"
    echo "-h/--help: shows help page"
    exit 0
fi

if [ "$1" = "--verbose" ]; then
    echo "Username: $(id -un)"
    echo "Primary group: $(id -gn)"
    echo "All groups: $(id -Gn)"
    echo "Hostname: $(uname -n)"
    echo "Current directory: $PWD"
else
    echo "$(id -un)"
    echo "$(id -gn)"
    echo "$(id -Gn)"
    echo "$(uname -n)"
    echo "$PWD"
fi