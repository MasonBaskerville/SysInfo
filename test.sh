#!/usr/bin/env bash

ram(){
    while true; do
        total=$(free -m | awk '/Mem/ {print $2}')
        used=$(free -m | awk '/Mem/ {print $3}')
        percent=$(( used * 100 / total ))
        printf "%-8s: %s\n" "total" "$total"
        sleep 1
    done
}
ram