#!/bin/bash
system_helth() {
	cpu_usage=$(top -bn1 | awk '/Cpu/ { print int(100 - $8) }')
	memory_load=$(free | awk '/Mem:/ { print int(($7/$2)*100) }')
	timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
	if [ "$cpu_usage" -ge 4 ] && [ "$memory_load" -le 50 ]; then
		echo "Cup load is $cpu_usage and Memory avaliable is $memory_load on $timestamp." >> log.txt
	elif [ "$memory_load" -le 20 ]; then
		 echo "Cup load is $cpu_usage on $timestamp." >> log.txt
	elif [ "$cpu_usage" -ge 80 ]; then	
		
		echo "Cup load is $cpu_usage and Memory avaliable is $memory_load on $timestamp." >> log.txt
	else
		echo "Cpu: $cpu_usage Mem: $memory_load"
	fi
}

system_helth

system_health2() {

    cpu_usage=$(top -bn1 | awk '/Cpu/ {printf "%.2f", 100 - $8}')
    memory_load=$(free | awk '/Mem:/ {printf "%.2f", ($7/$2)*100}')

    timestamp=$(date +"%Y-%m-%d_%H-%M-%S")

    if (( $(echo "$cpu_usage >= 80" | bc -l) )) && (( $(echo "$memory_load <= 20" | bc -l) )); then
        echo "[$timestamp] High CPU: $cpu_usage% and Low Memory: $memory_load%" >> log.txt

    elif (( $(echo "$cpu_usage >= 80" | bc -l) )); then
        echo "[$timestamp] High CPU: $cpu_usage%" >> log.txt

    elif (( $(echo "$memory_load <= 20" | bc -l) )); then
        echo "[$timestamp] Low Memory: $memory_load%" >> log.txt

    else
        echo "CPU: $cpu_usage%  MEM: $memory_load%"
    fi
}

system_health2

