#!/bin/bash

# Установим размеры мира
WIDTH=80
HEIGHT=24

# Размер чанка
CHUNK_SIZE=10

# Скорость игрока
PLAYER_SPEED=1

# Типы биомов
BIOME_TYPES=("forest" "desert" "snow" "swamp" "volcano")

# Цвета
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
MAGENTA='\033[0;35m'
CYAN='\033[0;36m'
WHITE='\033[0;37m'
RESET='\033[0m'

# Позиции игрока
player_x=$((WIDTH / 2))
player_y=$((HEIGHT / 2))
player_health=100
player_potions=3
player_gold=0
player_level=1
player_exp=0
exp_next_level=50

# Ассоциативные массивы
declare -A chunks
declare -A mobs
declare -A items
declare -A structures

# Сообщения
messages=()
MAX_MESSAGES=5

# Функция для добавления сообщения
add_message() {
    messages=("$1" "${messages[@]:0:$((MAX_MESSAGES-1))}")
}

# Функция для генерации чанка
generate_chunk() {
    local x=$1
    local y=$2
    local biome=${BIOME_TYPES[$((RANDOM % ${#BIOME_TYPES[@]}))]}
    local chunk_key="${x}_${y}"

    # Заполнение чанка символами и цветами
    for ((i=0; i<CHUNK_SIZE; i++)); do
        for ((j=0; j<CHUNK_SIZE; j++)); do
            # Простое заполнение для примера
            case $biome in
                "forest")
                    symbol="♣"
                    color=$GREEN
                    ;;
                "desert")
                    symbol="≈"
                    color=$YELLOW
                    ;;
                "snow")
                    symbol="❄"
                    color=$CYAN
                    ;;
                "swamp")
                    symbol="†"
                    color=$BLUE
                    ;;
                "volcano")
                    symbol="▲"
                    color=$RED
                    ;;
            esac
            chunks[$chunk_key,$i,$j]="$color$symbol$RESET"
        done
    done

    # Генерация мобов (20% вероятность)
    if (( RANDOM % 5 == 0 )); then
        local mob_x=$(( RANDOM % CHUNK_SIZE ))
        local mob_y=$(( RANDOM % CHUNK_SIZE ))
        local world_x=$((x * CHUNK_SIZE + mob_x))
        local world_y=$((y * CHUNK_SIZE + mob_y))
        
        mob_types=("goblin" "orc" "spider")
        mob_type=${mob_types[$((RANDOM % ${#mob_types[@]}))]}
        mob_health=$((20 + RANDOM % 30))
        mob_damage=$((5 + RANDOM % 10))
        mobs["$world_x:$world_y"]="$mob_type:$mob_health:$mob_damage"
    fi

    # Генерация предметов (30% вероятность)
    if (( RANDOM % 10 < 3 )); then
        local item_x=$(( RANDOM % CHUNK_SIZE ))
        local item_y=$(( RANDOM % CHUNK_SIZE ))
        local world_x=$((x * CHUNK_SIZE + item_x))
        local world_y=$((y * CHUNK_SIZE + item_y))
        
        item_types=("health" "potion" "gold")
        item_type=${item_types[$((RANDOM % ${#item_types[@]}))]}
        items["$world_x:$world_y"]=$item_type
    fi

    # Генерация структур (10% вероятность)
    if (( RANDOM % 10 == 0 )); then
        local struct_x=$(( RANDOM % CHUNK_SIZE ))
        local struct_y=$(( RANDOM % CHUNK_SIZE ))
        local world_x=$((x * CHUNK_SIZE + struct_x))
        local world_y=$((y * CHUNK_SIZE + struct_y))
        
        struct_types=("house" "tree" "rock")
        struct_type=${struct_types[$((RANDOM % ${#struct_types[@]}))]}
        structures["$world_x:$world_y"]=$struct_type
    fi
}

# Функция для отрисовки мира
draw_world() {
    clear
    for ((i=0; i<HEIGHT; i++)); do
        for ((j=0; j<WIDTH; j++)); do
            chunk_x=$((j / CHUNK_SIZE))
            chunk_y=$((i / CHUNK_SIZE))
            chunk_key="${chunk_x}_${chunk_y}"
            
            # Генерируем чанк если нужно
            if [[ -z "${chunks[$chunk_key,0,0]}" ]]; then
                generate_chunk $chunk_x $chunk_y
            fi
            
            # Получаем символ из чанка
            local chunk_i=$((i % CHUNK_SIZE))
            local chunk_j=$((j % CHUNK_SIZE))
            symbol=${chunks[$chunk_key,$chunk_j,$chunk_i]}
            
            # Проверяем структуры
            struct_key="$j:$i"
            if [[ -n "${structures[$struct_key]}" ]]; then
                case ${structures[$struct_key]} in
                    "house") symbol="${RED}⌂${RESET}" ;;
                    "tree") symbol="${GREEN}♠${RESET}" ;;
                    "rock") symbol="${WHITE}♦${RESET}" ;;
                esac
            fi
            
            # Проверяем предметы
            if [[ -n "${items[$struct_key]}" ]]; then
                case ${items[$struct_key]} in
                    "health") symbol="${RED}❤${RESET}" ;;
                    "potion") symbol="${MAGENTA}⚗${RESET}" ;;
                    "gold") symbol="${YELLOW}¤${RESET}" ;;
                esac
            fi
            
            # Проверяем мобов
            if [[ -n "${mobs[$struct_key]}" ]]; then
                mob_type=${mobs[$struct_key]%%:*}
                case $mob_type in
                    "goblin") symbol="${RED}G${RESET}" ;;
                    "orc") symbol="${RED}O${RESET}" ;;
                    "spider") symbol="${RED}S${RESET}" ;;
                esac
            fi
            
            # Отрисовываем игрока
            if [ $player_x == $j ] && [ $player_y == $i ]; then
                echo -ne "${YELLOW}@${RESET}" # Игрок
            else
                echo -ne "${symbol:- }" # Пустое пространство если не определено
            fi
        done
        echo
    done

    # Отображение UI
    echo -e "Уровень: $player_level | Опыт: $player_exp/$exp_next_level | Здоровье: $player_health | Зелья: $player_potions | Золото: $player_gold"
    echo -e "Сообщения:"
    for ((i=0; i<${#messages[@]}; i++)); do
        echo " - ${messages[$i]}"
    done
}

# Функция для генерации начального мира
generate_initial_world() {
    for ((x=-1; x<=WIDTH/CHUNK_SIZE+1; x++)); do
        for ((y=-1; y<=HEIGHT/CHUNK_SIZE+1; y++)); do
            generate_chunk $x $y
        done
    done
}

# Функция для перемещения игрока
move_player() {
    local dx=$1
    local dy=$2
    local new_x=$((player_x + dx))
    local new_y=$((player_y + dy))

    # Проверка границ мира
    if ((new_x >= 0 && new_x < WIDTH && new_y >= 0 && new_y < HEIGHT)); then
        player_x=$new_x
        player_y=$new_y
        return 0
    fi
    return 1
}

# Функция для проверки столкновений
check_collisions() {
    key="$player_x:$player_y"
    
    # Проверка предметов
    if [[ -n "${items[$key]}" ]]; then
        case ${items[$key]} in
            "health")
                player_health=$((player_health + 15))
                if [ $player_health -gt 100 ]; then
                    player_health=100
                fi
                add_message "Вы нашли аптечку! +15 HP"
                ;;
            "potion")
                player_potions=$((player_potions + 1))
                add_message "Вы нашли зелье!"
                ;;
            "gold")
                amount=$((5 + RANDOM % 16))
                player_gold=$((player_gold + amount))
                add_message "Вы нашли $amount золота!"
                ;;
        esac
        unset items[$key]
    fi
    
    # Проверка мобов
    if [[ -n "${mobs[$key]}" ]]; then
        IFS=':' read -r mob_type mob_health mob_damage <<< "${mobs[$key]}"
        player_health=$((player_health - mob_damage))
        add_message "Вас атаковал $mob_type! -$mob_damage HP"
        
        if [ $player_health -le 0 ]; then
            add_message "Вы погибли!"
            sleep 2
            exit 0
        fi
    fi
}

# Функция для боя
attack_mob() {
    for key in "${!mobs[@]}"; do
        if [[ "$key" == "$player_x:$((player_y-1))" || "$key" == "$player_x:$((player_y+1))" || 
              "$key" == "$((player_x-1)):$player_y" || "$key" == "$((player_x+1)):$player_y" ]]; then
            IFS=':' read -r mob_type mob_health mob_damage <<< "${mobs[$key]}"
            damage=$((10 + RANDOM % 15))
            new_health=$((mob_health - damage))
            
            if [ $new_health -le 0 ]; then
                unset mobs[$key]
                exp_gain=$((5 + RANDOM % 11))
                gold_gain=$((1 + RANDOM % 10))
                player_exp=$((player_exp + exp_gain))
                player_gold=$((player_gold + gold_gain))
                add_message "Вы убили $mob_type! +$exp_gain опыта, +$gold_gain золота"
                
                # Проверка уровня
                if [ $player_exp -ge $exp_next_level ]; then
                    player_level=$((player_level + 1))
                    player_exp=$((player_exp - exp_next_level))
                    exp_next_level=$((exp_next_level * 2))
                    player_health=100
                    add_message "Достигнут уровень $player_level! Здоровье восстановлено"
                fi
            else
                mobs[$key]="$mob_type:$new_health:$mob_damage"
                add_message "Вы атаковали $mob_type! -$damage HP"
            fi
            return
        fi
    done
    add_message "Нет мобов рядом для атаки"
}

# Основная функция игры
main() {
    generate_initial_world
    add_message "Добро пожаловать в игру!"
    add_message "Используйте WASD для движения, ПРОБЕЛ для атаки"
    add_message "H - использовать зелье, Q - выход"
    
    while true; do
        draw_world
        check_collisions
        
        # Читаем пользовательский ввод
        read -rsn1 key
        case "$key" in
            "w"|"W") move_player 0 -1 ;; # Вверх
            "s"|"S") move_player 0 1 ;;  # Вниз
            "a"|"A") move_player -1 0 ;;  # Влево
            "d"|"D") move_player 1 0 ;;   # Вправо
            " ") # Атака
                attack_mob
                ;;
            "h"|"H") # Использовать зелье
                if [ $player_potions -gt 0 ]; then
                    player_health=$((player_health + 30))
                    if [ $player_health -gt 100 ]; then
                        player_health=100
                    fi
                    player_potions=$((player_potions - 1))
                    add_message "Использовано зелье лечения! +30 HP"
                else
                    add_message "Нет зелий!"
                fi
                ;;
            "q"|"Q") # Выход
                break
                ;;
        esac
    done
}

# Запуск игры
main