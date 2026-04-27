#!/bin/bash

if [ -z "$1" ] || [ ! -d "$1" ]; then
    echo "Помилка: вкажіть шлях до існуючої директорії."
    exit 1
fi

TARGET_DIR=$1

HIDDEN_COUNT=$(find "$TARGET_DIR" -maxdepth 1 -name ".*" ! -name "." ! -name ".." | wc -l)

echo "У директорії '$TARGET_DIR' знайдено прихованих файлів: $HIDDEN_COUNT"