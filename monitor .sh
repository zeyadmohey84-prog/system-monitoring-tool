#!/bin/bash

LOG_FILE="system_report_$(date +%Y-%m-%d).log"

cpu_usage() {
    echo "===== CPU USAGE ====="
    top -bn1 | grep "Cpu(s)" | awk '{print "CPU Usage: " 100 - $8 "%"}'
}

ram_usage() {
    echo "===== RAM USAGE ====="
    free -h
}

disk_usage() {
    echo "===== DISK USAGE ====="
    df -h
}

processes() {
    echo "===== RUNNING PROCESSES ====="
    ps aux --sort=-%cpu | head -10
}

full_report() {
    echo "===================================="
    echo "       SYSTEM MONITORING REPORT"
    echo "===================================="
    echo "Date: $(date)"
    echo

    cpu_usage
    echo

    ram_usage
    echo

    disk_usage
    echo

    processes
}

save_report() {
    full_report > "$LOG_FILE"
    echo
    echo "Report saved successfully to:"
    echo "$LOG_FILE"
}

while true
do
    echo
    echo "===================================="
    echo "       SYSTEM MONITORING TOOL"
    echo "===================================="
    echo "1. Show CPU Usage"
    echo "2. Show RAM Usage"
    echo "3. Show Disk Usage"
    echo "4. Show Running Processes"
    echo "5. Show Full System Report"
    echo "6. Save Report to Log File"
    echo "7. Exit"
    echo "===================================="

    read -p "Enter your choice: " choice

    case $choice in

        1)
            cpu_usage
            ;;

        2)
            ram_usage
            ;;

        3)
            disk_usage
            ;;

        4)
            processes
            ;;

        5)
            full_report
            ;;

        6)
            save_report
            ;;

        7)
            echo "Exiting..."
            exit
            ;;

        *)
            echo "Invalid choice!"
            ;;

    esac
done
