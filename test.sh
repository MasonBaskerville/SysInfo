#!/usr/bin/env bash
cpu_json(){
    model=$(lscpu | grep "Model name" | cut -d: -f2 | sed 's/^ *//')
    cores=$(lscpu | grep "Core(s) per socket" | cut -d: -f2 | sed 's/^ *//')
    threads=$(lscpu | grep "Thread(s) per core" | cut -d: -f2 |  sed 's/^ *//')
    printf '{"cpu_model": "%s", "Cores": %s, "threads_per_core": %s}\n' "$model" "$cores" "$threads"
}
cpu_json