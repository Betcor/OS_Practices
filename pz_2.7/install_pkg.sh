#!/bin/bash

if [ -z "$1" ]; then
    echo "Помилка: вкажіть назву пакета."
    exit 1
fi

PACKAGE=$1

if dpkg -l | grep -q "^ii  $PACKAGE "; then
    echo "Пакет '$PACKAGE' вже встановлений у системі."
else
    echo "Пакет '$PACKAGE' відсутній. Починаю інсталяцію..."
    sudo apt-get update
    sudo apt-get install -y "$PACKAGE"
    
    if [ $? -eq 0 ]; then
        echo "Пакет '$PACKAGE' успішно встановлено."
    else
        echo "Виникла помилка під час встановлення пакета."
    fi
fi