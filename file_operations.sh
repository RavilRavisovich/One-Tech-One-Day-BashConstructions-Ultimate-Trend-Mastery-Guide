#!/bin/bash

# Цвета
HEADER='\033[1;35m'
ACTION='\033[0;33m'
NC='\033[0m'

create_temp_dir() {
    local prefix=$1
    # Кроссплатформенное создание временной директории
    local temp_dir
    if mktemp --version &>/dev/null; then
        temp_dir=$(mktemp -d -t "${prefix}_XXXXXX")
    else
        temp_dir=$(mktemp -d -t "${prefix}")
    fi
    echo "$temp_dir"
}

# Главная функция демонстрации
demo_file_operations() {
    echo -e "${HEADER}=== ДЕМО: Работа с файлами ===${NC}"
    local work_dir
    work_dir=$(create_temp_dir "bash_demo")
    echo -e "${ACTION}Создана временная директория: $work_dir${NC}"
    cd "$work_dir" || exit 1

    # Создание файлов
    echo -e "\n${ACTION}Создание файлов:${NC}"
    touch "file1.txt" "file2.log"
    echo "Пример содержимого" > "data.txt"
    ls -l

    # Копирование и перемещение
    echo -e "\n${ACTION}Копирование:${NC}"
    cp "data.txt" "backup_data.txt"
    mkdir "logs"
    mv "file2.log" "logs/"
    echo "Содержимое папки logs:"
    ls logs/

    # Поиск файлов
    echo -e "\n${ACTION}Поиск файлов:${NC}"
    find . -name "*.txt" -print

    # Чтение файлов
    echo -e "\n${ACTION}Чтение файлов:${NC}"
    cat "data.txt"
    echo -e "\n${ACTION}Построчное чтение:${NC}"
    while IFS= read -r line; do
        echo "▶ $line"
    done < "data.txt"

    # Статистика файлов
    echo -e "\n${ACTION}Статистика:${NC}"
    wc -l "data.txt"
    du -sh .

    # Архивирование
    echo -e "\n${ACTION}Архивирование:${NC}"
    tar -czf "archive.tar.gz" ./*.txt
    file "archive.tar.gz"

    # Очистка
    cd - >/dev/null || exit 1
    rm -rf "$work_dir"
    echo -e "\n${ACTION}Временные файлы удалены!${NC}"
    echo -e "${HEADER}Демонстрация завершена!${NC}"
}

# Проверка запуска (для самостоятельного выполнения)
if [ "${BASH_SOURCE[0]}" = "$0" ]; then
    demo_file_operations
fi