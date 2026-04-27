#!/bin/bash

if [ -z "$1" ]; then
    echo "Помилка: вкажіть IP-адресу як аргумент."
    echo "Приклад: $0 192.168.1.1"
    exit 1
fi

IP=$1
FILE_PATH="$HOME/ping_report_$IP.txt"

if ping -c 3 "$IP" > /dev/null 2>&1; then
    ping -c 3 "$IP" > "$FILE_PATH"
    echo "Хост $IP доступний."
    echo "Шлях до файлу зі звітом: $FILE_PATH"
else
    echo "Хост $IP недоступний."
fi