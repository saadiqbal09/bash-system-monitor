#!/bin/bash

# --- Color Variables ---
BLUE='\033[1;34m'
GREEN='\033[1;32m'
CYAN='\033[1;36m'
YELLOW='\033[1;33m'
RED='\033[1;31m'
NC='\033[0m' # No Color

# --- Your Original Commands ---
time=$(date | awk '{print $4}')
date=$(date | awk '{print $1, $2, $3}')
up=$(uptime | awk '{print $3, $4}' | sed 's/,//')
last=$(last $USER | head -n 3) # Added head to keep it clean
ram_usage=$(free -h | xargs | awk '{print "Total: "$8" | Used: "$9" | Free: "$10" | Available: "$13}')
disk_usage=$(df -h | awk '$6 == "/" {print "Total: "$2" | Used: "$3" | Free: "$4" | Usage: "$5}')
cpu_process=$(ps -eo comm,%cpu --sort=-%cpu | head -n 6)

# --- The UI Layout ---
clear
echo -e "${BLUE}======================================================================${NC}"
echo -e "${GREEN}             SYSTEM MONITORING DASHBOARD - USER: $USER ${NC}"
echo -e "${BLUE}======================================================================${NC}"

echo -e "${CYAN} [DATE]${NC} $date          ${CYAN}[TIME]${NC} $time"
echo -e "${CYAN} [UPTIME]${NC} $up"
echo -e "${BLUE}----------------------------------------------------------------------${NC}"

echo -e "${YELLOW} >>> RAM UTILIZATION${NC}"
echo -e " $ram_usage"

echo -e "\n${YELLOW} >>> DISK UTILIZATION (Root)${NC}"
echo -e " $disk_usage"

echo -e "\n${YELLOW} >>> TOP CPU PROCESSES${NC}"
echo -e "${RED}$cpu_process${NC}"

echo -e "\n${YELLOW} >>> RECENT LOGIN HISTORY${NC}"
echo -e "$last"

echo -e "${BLUE}======================================================================${NC}"
