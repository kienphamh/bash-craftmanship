#!/usr/bin/env bash


if [ "$1" = "--help" ] || [ "$1" = "-h" ]; then
    echo "Run: ./2_4_mr_proper.sh [--delete] [-h]"
    echo "--delete: actually remove matched files"
    echo "-h/--help: shows help page"
    exit 0
fi

mapfile -t files < <(find ~ \( -name "*~" -o -name "core" \) -type f)

count=${#files[@]}

if [ "$1" = "--delete" ]; then
    removed=0
    for f in "${files[@]}"; do
        echo "Removing: $f"
        rm "$f"
        ((removed++))
    done
    echo ""
    echo "Summary: $count matched, $removed removed."
else
    for f in "${files[@]}"; do
        echo "Would remove: $f"
    done
    echo ""
    echo "Summary: $count matched."
fi