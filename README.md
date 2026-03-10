# bash-system-monitor
# 🖥️ Bash System Monitoring Dashboard

A lightweight, automated System Monitoring Dashboard written entirely in Bash. 

This project was built to automate the manual process of checking system health. Instead of running multiple separate commands, this script aggregates critical system metrics and parses them into a clean, color-coded terminal interface using Linux text-processing utilities.

## 🚀 Features
* **Real-Time RAM Utilization:** Parses `free -h` to show total, used, and available memory.
* **Disk Usage Tracking:** Uses `df -h` to monitor root directory capacity and percentage used.
* **CPU Process Monitoring:** Leverages `ps` to instantly display the top 6 CPU-consuming processes.
* **System Uptime & Login History:** Tracks how long the server has been running and recent user logins.
* **Custom UI:** Implements ANSI escape codes for a readable, color-coded output.

## 🛠️ Tech Stack & Tools Used
* **Language:** Bash Scripting
* **Core Utilities:** `awk`, `sed`, `grep`, `xargs`
* **System Commands:** `free`, `df`, `uptime`, `ps`, `last`

## ⚙️ How to Run

1. Clone the repository:
   ```bash
   git clone [https://github.com/saadiqbal09/bash-system-monitor.git](https://github.com/saadiqbal09/bash-system-monitor.git)
   cd bash-system-monitor
