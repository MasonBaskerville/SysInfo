#!/usr/bin/env bash
cpu(){
    model=$(lscpu | grep "Model name" | cut -d: -f2 | sed 's/^ *//')
    cores=$(lscpu | grep "Core(s) per socket" | cut -d: -f2 | sed 's/^ *//')
    threads=$(lscpu | grep "Thread(s) per core" | cut -d: -f2 |  sed 's/^ *//')
    #echo "$model"
    #echo "$cores"
    #echo "$threads"
    printf "%-8s: %s\n" "model" "$model" 
    printf "%-8s: %s\n" "cores" "$cores" 
    printf "%-8s: %s\n" "threads" "$threads" 
}
ram(){
    total=$(free -m | awk '/Mem/ {print $2}')
    used=$(free -m | awk '/Mem/ {print $3}')
    echo $(( used * 100 / total ))

}

cpu | yad --text-info --title="SysInfo - CPU" --width=400 --height=300 &

(
    while true; do
        ram
        sleep 1
    done
) | yad --progress --title="demo" --width=400 --height=300 &
wait

#cpu | yad --text-info --title="demo" --width=400 --height=300
#ram | yad --progress --title="demo" --width=400 --height=300



#echo "hello from bash" | yad --text-info --title="demo" --width=400 --height=300
