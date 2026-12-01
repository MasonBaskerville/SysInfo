#!/usr/bin/env bash

# this is purely so i can get comfortable with using bash
appname="Sysinfo"
author="Mason B"
description="shows info about your computer"
version=0.1
sectionbreaker="==================================="
echo "$sectionbreaker"
echo "$appname v$version"
echo "$sectionbreaker"
echo ""
echo "Author : $author"
echo "description : $description"
echo ""

general_info(){
    today=$(date)
    currentuser=$(whoami)
    echo "General Information"
    echo "$sectionbreaker"
    echo "Date : $today"
    echo "User : $currentuser"
    echo ""
   
}


#gather system details
system_details(){
    echo "System Info"
    echo "$sectionbreaker"
    kernel_name=$(uname -s)
    kernel_version=$(uname -r)
    machine_architecture=$(uname -m)
    hostname=$(uname -n)
    operating_system=$(cat /etc/os-release | grep "PRETTY_NAME" | cut -d= -f2 | tr -d '"')

    printf "%-8s: %s\n" "Kernel" "$kernel_name"
    printf "%-8s: %s\n" "OS" "$operating_system"
    printf "%-8s: %s\n" "Kernel version" "$kernel_version"
    printf "%-8s: %s\n" "Architecture" "$machine_architecture"
    printf "%-8s: %s\n" "Network Name" "$hostname"

}

cpu_details(){
    #CPU details
    echo -e "\nCPU Details"
    echo "$sectionbreaker"
    model_name=$(lscpu | grep "Model name")
    cores=$(lscpu | grep "Core(s)")
    threads=$(lscpu | grep "Thread(s) per core")
    l2_cache=$(lscpu | grep "L2 cache")
    l3_cache=$(lscpu | grep "L3 cache")
    printf "%s\n" "$model_name"
    printf "%s\n" "$cores"
    printf "%s\n" "$threads"
    printf "%s\n" "$l2_cache"
    printf "%s\n" "$l3_cache"
    echo "$sectionbreaker"
}

ram_details(){
    #RAM details
    echo -e "\nRAM Info"
    echo "$sectionbreaker"
    total=$(free -h | grep -E "total|Mem")
    printf "%s\n" "$total"
    echo "$sectionbreaker"
}

storage_details(){
    #Storage details
    echo -e "\nStorage Info"
    echo "$sectionbreaker"
    size=$(df -h --output=size / | tail -n +2)
    used=$(df -h --output=used / | tail -n +2)
    left=$(df -h --output=avail / | tail -n +2)
    percent=$(df -h --output=pcent / | tail -n +2)
    printf "%-8s: %s\n" "Size" "$size"
    printf "%-8s: %s\n" "Used" "$used"
    printf "%-8s: %s\n" "Remaining" "$left"
    printf "%-8s: %s\n"  "Percentage used" "$percent"
    echo "$sectionbreaker"
}

gpu_info(){
    #GPU Info
    echo -e "\nGPU Info"
    echo "$sectionbreaker"
    gpu1=$(lspci | grep -iE "vga|3d|display" | cut -d: -f3 | tr -d '[]' | head -n 1 )
    gpu2=$(lspci | grep -iE "vga|3d|display" | cut -d: -f3 | tr -d '[]' | sed -n '2p' )
    printf "%-8s: %s\n" "GPU1" "$gpu1"

    #checks if a secondary gpu is present
    if [[ -z "$gpu2" ]]; then
        echo ""
    else
        echo "GPU2    : $gpu2"
    fi
}
watch(){
    tput smcup
    trap 'tput rmcup' EXIT
    height=$(( $(tput lines) -1 ))
    static_text=$(general_info; system_details; cpu_details; gpu_info; )

    while true; do
        live_text=$(ram_details; storage_details;)
        tput cup 0 0
        printf "%s\n" "$static_text" "$live_text" | head -n "$height"
        tput ed
        sleep 1
    done
}

if [[ "$1" == "cpu" ]]; then
    cpu_details
elif [[ "$1" == "gpu" ]]; then
    gpu_info
elif [[ "$1" == "ram" ]]; then
    ram_details
elif [[ "$1" == "sys" ]]; then
    system_details
elif [[ "$1" == "gen" ]]; then
    general_info
elif [[ "$1" == "sto" ]]; then
    storage_details
elif [[ "$1" == "wat" ]]; then
    watch
else
    echo "invalid argument"
fi



