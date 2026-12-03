#!/usr/bin/env bash
export GDK_BACKEND=x11

key=$(( RANDOM * $$ ))

echo "this text never changes" | yad --plug="$key" --tabnum=1 --text-info & pid1=$!

(
    while true; do
        echo "#Time: $(date +%T)"
        echo 50
        sleep 1
    done
) | yad --plug="$key" --tabnum=2 --progress & pid2=$!

yad --paned --key="$key" --orient=vert --splitter=150 --width=400 --height=350
kill "$pid1" "$pid2" 2>/dev/null