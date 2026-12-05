#!/usr/bin/env bash
export GDK_BACKEND=x11

key=$(( RANDOM * $$ ))

gen(){
    today=$(date)
    currentuser=$(whoami)
    echo "$today"
    echo "$currentuser"
}

sys(){
    kernel_name=$(uname -s)
    kernel_version=$(uname -r)
    machine_architecture=$(uname -m)
    hostname=$(uname -n)
    os=$(cat /etc/os-release | grep "PRETTY_NAME" | cut -d= -f2 | tr -d '"')
    printf "%-8s: %s\n" "Kernel" "$kernel_name"
    printf "%-8s: %s\n" "OS" "$os"
    printf "%-8s: %s\n" "Kernel version" "$kernel_version"
    printf "%-8s: %s\n" "Architecture" "$machine_architecture"
    printf "%-8s: %s\n" "Network Name" "$hostname"

}

cpu(){
    model_name=$(lscpu | grep "Model name" | cut -d: -f2 | sed 's/^ *//')
    cores=$(lscpu | grep "Core(s)" | cut -d: -f2 | sed 's/^ *//')
    threads=$(lscpu | grep "Thread(s) per core" | cut -d: -f2 | sed 's/^ *//')
    l2_cache=$(lscpu | grep "L2 cache" | cut -d: -f2 | sed 's/^ *//')
    l3_cache=$(lscpu | grep "L3 cache" | cut -d: -f2 | sed 's/^ *//')
    printf "%-8s: %s\n" "Model" "$model_name"
    printf "%-8s: %s\n" "Cores" "$cores"
    printf "%-8s: %s\n" "Threads per core" "$threads"
    printf "%-8s: %s\n" "L2 cache" "$l2_cache"
    printf "%-8s: %s\n" "L3 cache" "$l3_cache"
}

ram(){
    while true; do
        total=$(free -m | awk '/Mem/ {print $2}')
        used=$(free -m | awk '/Mem/ {print $3}')
        percent=$(( used * 100 / total ))
        echo "# RAM: $used MiB / $total MiB ($percent%)"
        echo "$percent"
        #printf "%-8s: %s\n" "total" "$total"
        sleep 1
    done
}

temp(){
    cpu=$(sensors | grep -E "Tctl|Tdie|Package id 0" | head -n 1)
    echo "cpu temp: $cpu"
}

static_panel(){
    gen
    echo ""
    echo "<big><b><u>System</u></b></big>"
    sys
    echo ""
    echo "<big><b><u>CPU</u></b></big>"
    cpu
}
live_panel(){
    ram

}



static_panel | yad --plug="$key" --tabnum=1 --text-info --formatted & pid1=$!

live_panel | yad --plug="$key" --tabnum=2 --progress & pid2=$!

yad --paned --key="$key" --orient=hor --splitter=450 --width=1000 --height=650 --title="SysInfo"
kill "$pid1" "$pid2" 2>/dev/null