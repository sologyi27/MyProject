 #!/bin/bash

LOG_DIR=~/myproject/logs
LOG_FILE="$LOG_DIR/weather.log"
DATE=$(date '+%Y-%m-%d %H:%M:%S')

mkdir -p "$LOG_DIR"
{
echo "[$DATE] Weather report :"  
curl -s  wttr.in 
echo -e  "\n------------------------\n"  
} >> "$LOG_FILE" 2>> "$LOG_DIR/error.log"


