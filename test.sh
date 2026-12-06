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
general(){
    today=$(date +%F)
    user=$(whoami)
    echo "$today"
    echo "Hello, $user!"
    echo ""
}
system(){
    echo "<big><u><b>System</b></u></big>"
    kernel_name=$(uname -s)
    kernel_version=$(uname -r)
    machine_arch=$(uname -m)
    hostname=$(uname -n)
    os=$(cat /etc/os-release | grep "PRETTY_NAME" | cut -d= -f2 | tr -d '"')
    echo "Kernel : $kernel_name"
    echo "OS : $os"
    echo "Version : $kernel_version"
    echo "Architecture : $machine_arch"
    echo "Network Name : $hostname"
    echo ""
}
cpu(){
    echo "<big><u><b>CPU</b></u></big>"
    model_name=$(lscpu | grep "Model name" | cut -d: -f2 | sed 's/^ *//')
    cores=$(lscpu | grep "Core(s)" | cut -d: -f2 | sed 's/^ *//')
    threads=$(lscpu | grep "Thread(s) per core" | cut -d: -f2 | sed 's/^ *//')
    total_threads=$(( threads * cores ))
    echo "Model : $model_name"
    echo "Cores : $cores"
    echo "Threads per core : $threads"
    echo "Total Threads : $total_threads"
    echo ""

}
storage(){
    echo "<big><u><b>Storage</b></u></big>"
    size=$(df -h --output=size / | tail -n +2)
    used=$(df -h --output=used / | tail -n +2)
    left=$(df -h --output=avail / | tail -n +2)
    percent=$(df -h --output=pcent / | tail -n +2)
    echo "Size : $size"
    echo "Used : $used"
    echo "Remaining : $left"
    echo "Percentage used : $percent"
    echo ""
}
gpu(){
    echo "<big><u><b>GPU</b></u></big>"
    gpu1=$(lspci | grep -iE "vga|3d|display" | cut -d: -f3 | tr -d '[]' | head -n 1)
    gpu2=$(lspci | grep -iE "vga|3d|display" | cut -d: -f3 | tr -d '[]' | sed -n '2p')
    echo "GPU1 : $gpu1"
    if [[ -z "$gpu2" ]]; then
        continue
    else
        echo "GPU2 : $gpu2"
    fi
    echo ""
}
gpu_temp(){
    identifier=$(glxinfo | grep "OpenGL renderer")
    if [[ "${identifier,,}" == *"amd"* || "${identifier,,}" == *"radeon"* ]]; then
        temp=$(cat /sys/class/drm/card*/device/hwmon/hwmon*/temp1_input | head)
        echo "$((temp / 1000))°C"
    elif [[ "${identifier,,}" == *"nvidia"* || "${identifier,,}" == *"rtx"* ]]; then
        temp=$(nvidia-smi --query-gpu=temperature.gpu --format=csv,noheader)
        echo "$temp"
    else
        echo ""
    fi
}
cpu_temp(){
    
    for dir in /sys/class/hwmon/hwmon*; do
        [[ -r "$dir/name" ]] || continue
        sensor_name="$(<"$dir/name")"
        if [[ $sensor_name == "k10temp" ]]; then
            temperature=$(cat $dir/temp1_input)
            whole=$((temperature / 1000))
            decimal=$(((temperature % 1000) / 100))
            printf "%d.%d°C\n" "$whole" "$decimal"
            
        elif [[ "$sensor_name" == "coretemp" ]]; then
            temperature=$(cat $dir/temp1_input)
            whole=$((temperature / 1000))
            decimal=$(((temperature % 1000) / 100))
            printf "%d.%d°C\n" "$whole" "$decimal"
            
        else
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
        echo "GPU : $(gpu_temp)"
        sleep 1
    done
}
static_panel(){
    general
    system
    cpu
    gpu
    storage
    
}

static_panel | yad --plug="$key" --tabnum=1 --text-info --formatted & pid1=$!
live_panel | yad --plug="$key" --tabnum=2 --progress --bar="RAM" & pid2=$!
temps_panel | yad --plug="$key" --tabnum=3 --text-info --listen & pid3=$!

yad --notebook --key="$key" --tab="Sys" --tab="RD" --tab="Temps" --width=1000 --height=650 --title="SysInfo" --no-buttons
kill "$pid1" "$pid2" "$pid3" 2>/dev/null
