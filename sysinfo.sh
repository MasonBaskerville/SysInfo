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

printf "%-8s: %s\n" "Kernel" "$kernel_name"
printf "%-8s: %s\n" "Kernel version" "$kernel_version"
printf "%-8s: %s\n" "Architecture" "$machine_architecture"
printf "%-8s: %s\n" "Network Name" "$hostname"