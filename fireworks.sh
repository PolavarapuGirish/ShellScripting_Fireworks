#!/usr/bin/env bash

# Colors
colors=(
  "\033[0;31m" # Red
  "\033[0;32m" # Green
  "\033[1;33m" # Yellow
  "\033[0;34m" # Blue
  "\033[0;35m" # Magenta
  "\033[0;36m" # Cyan
)
RESET="\033[0m"

# Hide cursor
tput civis
trap 'tput cnorm; echo; exit' INT TERM

while true; do
    # Random fortune (single line)
    fortune_text=$(fortune | tr '\n' ' ' | tr -s ' ')

    # Random color for this firework
    color=${colors[$((RANDOM % ${#colors[@]}))]}

    # Firework trail
    for i in {1..8}; do
        clear
        printf "\n%.0s" $(seq 1 $((10 - i)))   # move up
        printf "%*s\n" $((i*2)) "${color}*${RESET}"
        sleep 0.08
    done

    # Explosion: scatter stars
    clear
    rows=$(tput lines)
    cols=$(tput cols)
    for s in {1..40}; do   # 40 stars
        r=$((RANDOM % rows))
        c=$((RANDOM % cols))
        tput cup $r $c
        echo -ne "${color}*${RESET}"
    done
    sleep 1

    # Show the fortune in center
    clear
    center_row=$((rows / 2))
    center_col=$(( (cols - ${#fortune_text}) / 2 ))
    tput cup $center_row $center_col
    echo -e "${color}$fortune_text${RESET}"
    sleep 3
done
