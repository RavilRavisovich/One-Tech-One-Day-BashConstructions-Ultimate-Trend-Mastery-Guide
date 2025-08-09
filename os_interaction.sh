#!/bin/bash

# Стили
HEADER='\033[1;34m'
ACTION='\033[0;33m'
NC='\033[0m'

# Главная функция демонстрации
demo_os_interaction() {
    echo -e "${HEADER}=== ДЕМО: Взаимодействие с ОС ===${NC}"
    
    # Системная информация
    echo -e "\n${ACTION}Системная информация:${NC}"
    uname -a
    echo -e "\n${ACTION}Версия bash:${NC} $BASH_VERSION"
    
    # Процессы
    echo -e "\n${ACTION}Топ-5 процессов по CPU:${NC}"
    ps -eo pid,ppid,cmd,%cpu --sort=-%cpu | head -n 6
    
    # Сеть
    echo -e "\n${ACTION}Сетевые интерфейсы:${NC}"
    if command -v ip &> /dev/null; then
        ip -br address show | head -n 5
    elif command -v ifconfig &> /dev/null; then
        ifconfig | head -n 10
    else
        echo "Сетевые утилиты не найдены"
    fi
    
    # Пользователи
    echo -e "\n${ACTION}Текущие пользователи:${NC}"
    who -H
    
    # Переменные окружения
    echo -e "\n${ACTION}Переменные окружения:${NC}"
    printenv | grep -E 'USER|SHELL|HOME|PATH' | head -n 10
    
    # Системный мониторинг
    echo -e "\n${ACTION}Использование диска:${NC}"
    df -h / | awk 'NR==2 {print "Свободно: "$4"/"$2}'
    
    # Управление сервисами
    echo -e "\n${ACTION}Статус системных сервисов:${NC}"
    if command -v systemctl &> /dev/null; then
        systemctl list-units --type=service --state=running | head -n 5
    else
        echo "systemctl не доступен"
    fi
    
    # Планировщик задач
    echo -e "\n${ACTION}Задачи cron:${NC}"
    crontab -l 2>/dev/null || echo "Нет задач"
    
    # Хранилище пакетов
    echo -e "\n${ACTION}Поиск пакетов:${NC}"
    if command -v apt &> /dev/null; then
        apt search bash | head -n 3
    elif command -v yum &> /dev/null; then
        yum search bash | head -n 3
    elif command -v brew &> /dev/null; then
        brew search bash | head -n 3
    else
        echo "Менеджер пакетов не найден"
    fi
    
    echo -e "${HEADER}Демонстрация завершена!${NC}"
}

# Проверка запуска (для самостоятельного выполнения)
if [ "${BASH_SOURCE[0]}" = "$0" ]; then
    demo_os_interaction
fi