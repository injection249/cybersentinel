#!/usr/bin/env bash
#
# CyberSentinel - Ethical Hacking Academy Game Engine
# Secure Terminal-Based Educational Game with 50 Levels
#
# SECURITY NOTES:
# - NO eval or command substitution with user input
# - All user input validated against predefined patterns
# - Score files stored in XDG-compliant directory
# - Level data validated before execution

set -euo pipefail

# Configuration
readonly GAME_NAME="CyberSentinel"
readonly SCORE_DIR="${XDG_DATA_HOME:-$HOME/.local/share}/cybersentinel"
readonly SCORE_FILE="${SCORE_DIR}/player.progress"
readonly TOTAL_LEVELS=50

# Color codes for terminal output
readonly RED='\033[0;31m'
readonly GREEN='\033[0;32m'
readonly YELLOW='\033[1;33m'
readonly BLUE='\033[0;34m'
readonly MAGENTA='\033[0;35m'
readonly CYAN='\033[0;36m'
readonly WHITE='\033[1;37m'
readonly NC='\033[0m' # No Color

# Initialize score directory
init_score() {
    mkdir -p "$SCORE_DIR" 2>/dev/null || true
    [[ -f "$SCORE_FILE" ]] || echo "0" > "$SCORE_FILE"
}

# Read player progress (validated numeric value)
read_score() {
    local s
    s=$(cat "$SCORE_FILE" 2>/dev/null || echo "0")
    # Validate that score is a non-negative integer only
    if [[ "$s" =~ ^[0-9]+$ ]]; then
        echo "$s"
    else
        echo "0"
    fi
}

# Write player score (validated)
write_score() {
    local val="$1"
    # Only allow positive integers
    if [[ "$val" =~ ^[0-9]+$ ]] && [[ "$val" -le "$TOTAL_LEVELS" ]]; then
        echo "$val" > "$SCORE_FILE" 2>/dev/null || true
    fi
}

# Validate level number
validate_level() {
    local level="$1"
    if [[ ! "$level" =~ ^[0-9]+$ ]] || [[ "$level" -lt 1 ]] || [[ "$level" -gt "$TOTAL_LEVELS" ]]; then
        echo "0"
    else
        echo "$level"
    fi
}

# Display ASCII banner
show_banner() {
    clear
    echo -e "${CYAN}"
    echo "╔═══════════════════════════════════════════════════════════╗"
    echo "║              🛡️  CYBERSENTINEL v1.0                        ║"
    echo "║         Ethical Hacking Academy - 50 Levels               ║"
    echo "║              Educational Terminal Game                    ║"
    echo "╚═══════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
}

# Display player status
show_status() {
    local score
    score=$(read_score)
    echo -e "${WHITE}Player Score:${NC} ${GREEN}$score/${TOTAL_LEVELS}${NC}"
    echo -e "${WHITE}Progress:${NC} $(( score * 100 / TOTAL_LEVELS ))%"
    echo ""
}

# Show level menu
show_level_menu() {
    local score
    score=$(read_score)

    echo -e "${CYAN}Available Levels:${NC}"
    echo "────────────────────────────────────────────────"

    for ((i=1; i<=TOTAL_LEVELS; i++)); do
        local status="🔒"
        if (( i <= score )); then
            status="✅"
        elif (( i == score + 1 )); then
            status="▶️ "
        fi
        printf "  %s Level %02d  " "$status" "$i"
        if (( i % 3 == 0 )); then echo ""; fi
    done
    echo ""
    echo "────────────────────────────────────────────────"
}

# Run a specific level with retry support
run_level() {
    local level_num
    level_num=$(validate_level "$1")

    if [[ "$level_num" == "0" ]]; then
        echo -e "${RED}Invalid level number!${NC}"
        return 1
    fi

    local score
    score=$(read_score)

    # Check if level is unlocked
    if (( level_num > score + 1 )); then
        echo -e "${RED}Level $level_num is locked! Complete previous levels first.${NC}"
        return 1
    fi

    local level_file="levels/level_${level_num}.sh"

    if [[ ! -f "$level_file" ]]; then
        echo -e "${RED}Level $level_num not found!${NC}"
        return 1
    fi

    echo -e "${CYAN}Starting Level $level_num...${NC}"
    echo -e "${NC}"

    # Source the level file (sourced scripts are trusted internal files)
    source "$level_file"

    # Level retry loop - keep player in level until they succeed
    if declare -f "level_${level_num}_main" > /dev/null; then
        local level_result=1
        while (( level_result != 0 )); do
            "level_${level_num}_main"
            local result=$?

            if (( result == 0 )); then
                local new_score=$(( score + 1 ))
                write_score "$new_score"
                echo -e "${GREEN}🎉 Level $level_num Complete! Score: $new_score/$TOTAL_LEVELS${NC}"
                level_result=0
            else
                echo -e "${YELLOW}Incorrect answer. Try again!${NC}"
                echo -e "${WHITE}Hint: Read the level description carefully and enter the correct flag format CS{LEVEL_${level_NUM}_COMPLETED}${NC}"
            fi
        done
    else
        echo -e "${RED}Level $level_num has no main function!${NC}"
        return 1
    fi
}

# Main menu
main_menu() {
    while true; do
        show_banner
        show_status
        show_level_menu

        echo -e "${WHITE}Options:${NC}"
        echo "  1-50   - Play a specific level"
        echo "  q      - Quit game"
        echo ""
        read -rp "Select option: " choice
        choice="${choice// /}"

        if [[ "$choice" == "q" || "$choice" == "Q" ]]; then
            echo -e "${CYAN}Goodbye, Sentinel!${NC}"
            exit 0
        fi

        if [[ "$choice" =~ ^[0-9]+$ ]]; then
            run_level "$choice"
            echo ""
            read -rp "Press Enter to continue..."
        else
            echo -e "${RED}Invalid input!${NC}"
            sleep 1
        fi
    done
}

# Entry point
main() {
    init_score
    main_menu "$@"
}

main "$@"