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
echo "$sectionbreaker"
echo ""
today=$(date)
currentuser=$(whoami)
echo "General Information"
echo "$sectionbreaker"
echo "Date : $today"
echo "User : $currentuser"

#gather system details
kernelname=$(uname -s)
kernelv=$(uname -r)
machinea=$(uname -m)
hostname=$(uname -n)

echo "Kernel : $kernelname"
echo "Kernel Version : $kernelv"
echo "Architecture : $machinea"
echo "Network Name : $hostname"
