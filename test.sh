#!/usr/bin/env bash
export GDK_BACKEND=x11

key=$(( RANDOM * $$ ))

ram(){
    total=$(free -m | awk '/Mem/ {print $2}')
    used=$(free -m | awk '/Mem/ {print $3}')
    percent=$(( used * 100 / total ))
    echo "# RAM : $used MiB / $total MiB"
    echo "$percent"
}
cpu(){
    model_name=$(lscpu | grep "Model name" | cut -d: -f2 | sed 's/^ *//')
    cores=$(lscpu | grep "Cores(s)" | cut -d: -f2 | sed 's/^ *//')
    threads=$(lscpu | grep "Thread(s) per core" | cut -d: -f2 | sed 's/^ *//')
    printf "%-8s: %s/n" "Model" "$model_name"
    printf "%-8s: %s/n" "Cores" "$cores"
    printf "%-8s: %s/n" "Threads per core" "$threads"
}
temp(){
    cpu=$(awk '{printf "%.1f°C\n", $1/1000}' /sys/class/thermal/thermal_zone0/temp)
    echo "$cpu"
}
live_panel(){
    while true; do
        echo "1:$(ram)"
        sleep 5
    done
}
temps_panel(){
    while true; do
    printf "\n\f\n" 
        echo "CPU : $(temp)"
        sleep 1
    done
}
static_panel(){
    cpu
}

static_panel | yad --plug="$key" --tabnum=1 --text-info --formatted & pid1=$!
live_panel | yad --plug="$key" --tabnum=2 --progress --bar="RAM" & pid2=$!
temps_panel | yad --plug="$key" --tabnum=3 --text-info --listen & pid3=$!

yad --notebook --key="$key" --tab="static" --tab="Live" --tab="Temps" --width=1000 --height=650 --title="SysInfo" --no-buttons
kill "$pid1" "$pid2" "$pid3" 2>/dev/null
