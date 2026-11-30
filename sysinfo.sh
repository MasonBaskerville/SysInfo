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

today=$(date)
currentuser=$(whoami)
echo "General Information"
echo "$sectionbreaker"
echo "Date : $today"
echo "User : $currentuser"
echo ""
echo "System Info"
echo "$sectionbreaker"

#gather system details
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

#RAM details
echo -e "\nRAM Info"
echo "$sectionbreaker"
total=$(free -h | grep -E "total|Mem")
printf "%s\n" "$total"
echo "$sectionbreaker"

#Storage details
echo -e "\nStorage Info"
echo "$sectionbreaker"
size=$(df -h --output=size / | tail -n +2)
used=$(df -h --output=used / | tail -n +2)
left=$(df -h --output=avail / | tail -n +2)
percent=$(df -h --output=pcent / | tail -n +2)
printf "%-8s: %s\n" "Size: " "$size"
printf "%-8s: %s\n" "Used: " "$used"
printf "%-8s: %s\n" "Remaining: " "$left"
printf "%-8s: %s\n"  "Percentage used " "$percent"
echo "$sectionbreaker"

#GPU Info
gpus=$(lspci | grep -iE "vga|3d|display" | cut -d: -f3 | tr -d '[]' )
printf "%-8s: %s\n" "GPUS" "$gpus"

