#!/bin/bash

# Цвета для оформления
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# --- Основные функции ---
show_history() {
    echo -e "${YELLOW}История bash:${NC}"
    echo "Bash (Bourne Again Shell) был создан в 1989 году Брайаном Фоксом для проекта GNU."
    echo "Стал стандартным интерпретатором для большинства Linux-дистрибутивов и macOS."
    echo "Основные версии:"
    echo "  1.0 (1989), 2.0 (1996), 3.0 (2004), 4.0 (2009), 5.0 (2019)"
}

show_applicability() {
    echo -e "\n${YELLOW}Применяемость bash:${NC}"
    echo -e "${GREEN}•${NC} Интерактивная командная строка"
    echo -e "${GREEN}•${NC} Автоматизация задач (скрипты)"
    echo -e "${GREEN}•${NC} Управление системами и DevOps"
    echo -e "${GREEN}•${NC} Обработка текстовых данных"
    echo -e "${GREEN}•${NC} Системное администрирование"
}

show_analogs() {
    echo -e "\n${YELLOW}Аналоги и конкуренты bash:${NC}"
    echo -e "${BLUE}1. sh (Bourne Shell)${NC} - оригинал (1977)"
    echo -e "${BLUE}2. csh/tcsh${NC} - C-подобный синтаксис"
    echo -e "${BLUE}3. ksh${NC} - коммерческая версия"
    echo -e "${BLUE}4. zsh${NC} - улучшенное автодополнение"
    echo -e "${BLUE}5. fish${NC} - дружелюбный интерфейс"
    echo -e "${BLUE}6. PowerShell${NC} - для Windows"
}

show_usage_history() {
    echo -e "\n${YELLOW}Эволюция shell:${NC}"
    echo "1977: sh (Stephen Bourne)"
    echo "1978: csh (Bill Joy)"
    echo "1983: ksh (David Korn)"
    echo "1989: bash (Brian Fox)"
    echo "2004: zsh становится opensource"
    echo "2020: zsh - shell по умолчанию в macOS"
}

show_popularity_reasons() {
    echo -e "\n${YELLOW}Причины популярности bash:${NC}"
    echo -e "${GREEN}✓${NC} Совместимость с POSIX-стандартом"
    echo -e "${GREEN}✓${NC} Встроен во все Linux-системы"
    echo -e "${GREEN}✓${NC} Мощные возможности скриптинга"
    echo -e "${GREEN}✓${NC} Простота изучения базовых операций"
    echo -e "${GREEN}✓${NC} Гибкость работы с процессами и файлами"
}

# --- Интерактивное меню ---
show_menu() {
    clear
    echo -e "${YELLOW}МЕНЮ: Исследование Bash${NC}"
    echo "1. История bash"
    echo "2. Применение"
    echo "3. Аналоги"
    echo "4. Эволюция shell"
    echo "5. Причины популярности"
    echo "6. Все разделы"
    echo "7. Демонстрация конструкций"
    echo "8. Работа с файлами"
    echo "9. Взаимодействие с ОС"
    echo "0. Выход"
    echo -n "Выберите пункт: "
}

# --- Основная логика ---
while true; do
    show_menu
    read choice
    case $choice in
        1) show_history ;;
        2) show_applicability ;;
        3) show_analogs ;;
        4) show_usage_history ;;
        5) show_popularity_reasons ;;
        6)
            show_history
            show_applicability
            show_analogs
            show_usage_history
            show_popularity_reasons
            ;;
        7) 
            if [ -f "constructions.sh" ]; then
                source constructions.sh
                # Явный вызов функции демонстрации
                show_constructions
            else
                echo -e "${RED}Файл constructions.sh не найден!${NC}"
            fi
            ;;
        8) 
            if [ -f "file_operations.sh" ]; then
                source file_operations.sh
                # Явный вызов функции демонстрации
                demo_file_operations
            else
                echo -e "${RED}Файл file_operations.sh не найден!${NC}"
            fi
            ;;
        9) 
            if [ -f "os_interaction.sh" ]; then
                source os_interaction.sh
                # Явный вызов функции демонстрации
                demo_os_interaction
            else
                echo -e "${RED}Файл os_interaction.sh не найден!${NC}"
            fi
            ;;
        0) exit 0 ;;
        *) echo -e "${RED}Неверный выбор!${NC}" ;;
    esac
    echo -e "\n${BLUE}Нажмите Enter для продолжения...${NC}"
    read
done