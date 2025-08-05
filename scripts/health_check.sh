#!/bin/bash
set -e
LOG_FILE="$HOME/myproject/logs/health_check.log
log() { echo "$(date): $1" >> "$LOG_FILE";}
check_cpu() {
	load=$(uptime | awk -f "average:" "{print $2}" | awk "{print $1}" | tr -d ",")
if [ $(echo "$load > 1.0" | bc -l) -eq 1; then 
	log "High CPU Load: $load"
fi
}
	check_file(){
	count=$(find $HOME/myproject -type f | wc -l)
	log " Total files: $count "
}
	check_cpu
	check_files

