#!/bin/bash

# Стили оформления
HEADER='\033[1;36m'
EXAMPLE='\033[0;32m'
NC='\033[0m'

show_variables() {
    echo -e "${HEADER}1. Переменные:${NC}"
    local name="Alice"
    readonly PI=3.14
    echo -e "${EXAMPLE}Имя: $name, Число Пи: $PI${NC}"
}

show_conditionals() {
    echo -e "\n${HEADER}2. Условные операторы:${NC}"
    local score=85
    if [ "$score" -ge 90 ]; then
        echo "Отлично!"
    elif [ "$score" -ge 80 ]; then
        echo "Хорошо!"
    else
        echo "Удовлетворительно"
    fi
}

show_loops() {
    echo -e "\n${HEADER}3. Циклы:${NC}"
    
    echo -e "${EXAMPLE}Цикл for:${NC}"
    for i in 1 2 3; do
        echo "Итерация $i"
    done

    echo -e "\n${EXAMPLE}Цикл while:${NC}"
    counter=1
    while [ "$counter" -le 3 ]; do
        echo "Счетчик: $counter"
        counter=$((counter + 1))
    done

    echo -e "\n${EXAMPLE}Обработка файлов:${NC}"
    for file in *.sh; do
        echo "Найден скрипт: $file"
    done
}

greet() {
    local name=$1
    echo -e "${EXAMPLE}Привет, $name! Добро пожаловать в bash!${NC}"
}

show_functions() {
    echo -e "\n${HEADER}4. Функции:${NC}"
    greet "Василий"
}

show_arrays() {
    echo -e "\n${HEADER}5. Массивы:${NC}"
    local fruits=("Яблоко" "Апельсин" "Банан")
    fruits+=("Киви")
    echo -e "${EXAMPLE}Все фрукты:${NC}"
    for fruit in "${fruits[@]}"; do
        echo "- $fruit"
    done
    echo -e "${EXAMPLE}Первый фрукт: ${fruits[0]}${NC}"
}

show_comparison_operators() {
    echo -e "\n${HEADER}6. Операторы сравнения:${NC}"
    echo "-eq: равно"
    echo "-ne: не равно"
    echo "-lt: меньше чем"
    echo "-le: меньше или равно"
    echo "-gt: больше чем"
    echo "-ge: больше или равно"
}

# Главная функция демонстрации
show_constructions() {
    echo -e "\n${HEADER}=== Демонстрация конструкций Bash ===${NC}"
    show_variables
    show_conditionals
    show_loops
    show_functions
    show_arrays
    show_comparison_operators
    echo -e "\n${HEADER}Демонстрация завершена!${NC}"
}

# Проверка запуска (для самостоятельного выполнения)
if [ "${BASH_SOURCE[0]}" = "$0" ]; then
    show_constructions
fi