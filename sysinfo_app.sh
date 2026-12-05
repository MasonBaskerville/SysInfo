#!/usr/bin/env bash
export GDK_BACKEND=x11

key=$(( RANDOM + $$ ))

ram(){
    total=$(free -m | awk '/Mem/ {print $2}')
    used=$(free -m | awk '/Mem/ {print $3}')
    percent=$(( used * 100 / total ))
    #echo "# RAM : $used MiB / $total MiB"
    echo "$percent"
}
cpu(){
    model_name=$(lscpu | grep "Model name" | cut -d: -f2 | sed 's/^ *//')
    cores=$(lscpu | grep "Core(s)" | cut -d: -f2 | sed 's/^ *//')
    threads=$(lscpu | grep "Thread(s) per core" | cut -d: -f2 | sed 's/^ *//')
    total_threads=$(( threads * cores ))
    #printf "%-8s: %s/n" "Model" "$model_name"
    #printf "%-8s: %s/n" "Cores" "$cores"
    #printf "%-8s: %s/n" "Threads per core" "$threads"
    echo "Model : $model_name"
    echo "Cores : $cores"
    echo "Threads per core : $threads"
    echo "Total Threads : $total_threads"

}
cpu_temp(){
    count=0
    for dir in /sys/class/hwmon/hwmon*; do
        [[ -r "$dir/name" ]] || continue
        sensor_name="$(<"$dir/name")"
        if [[ $sensor_name == "k10temp" ]]; then
            temperature=$(cat /sys/class/hwmon/hwmon$count/temp1_input)
            whole=$((temperature / 1000))
            decimal=$(((temperature % 1000) / 100))
            printf "%d.%d°C\n" "$whole" "$decimal"
            ((count=count))
        elif [[ "$sensor_name" == "coretemp" ]]; then
            temperature=$(cat /sys/class/hwmon/hwmon$count/temp1_input)
            whole=$((temperature / 1000))
            decimal=$(((temperature % 1000) / 100))
            printf "%d.%d°C\n" "$whole" "$decimal"
            ((count=count))
        else
            ((count++))
            continue
        fi
    done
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
        echo "CPU : $(cpu_temp)"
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
