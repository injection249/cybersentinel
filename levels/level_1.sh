#!/usr/bin/env bash
# Level 1: Filesystem Basics - Find and Read
# Mission: Locate the hidden configuration file in the system
# Command: use `find` and `cat` to discover the flag

level_1_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 1: Filesystem Basics${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Locate the hidden configuration file"
    echo -e "${WHITER}Hint:${NC} Use 'find' to search for config files in /etc"
    echo -e "${WHITE}Command:${NC} find /etc -name '*.conf' 2>/dev/null | head -5"
    echo ""
    read -rp "Enter path found or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Look for configuration files in /etc directory${NC}"
        echo -e "${WHITE}Use: find /etc -type f -name '*.conf'${NC}"
        read -rp "Enter path found or type 'flag' to submit: " user_input
    fi

    if [[ -f "$user_input" ]]; then
        content=$(cat "$user_input" 2>/dev/null)
        if echo "$content" | grep -q "CS{LEVEL_1_COMPLETED}"; then
            echo -e "${GREEN}🎉 Level 1 Complete! Flag found:${NC} CS{LEVEL_1_COMPLETED}"
            return 0
        else
            echo -e "${YELLOW}File found but no valid flag inside${NC}"
            return 1
        fi
    else
        echo -e "${RED}File not found at that path. Try again!${NC}"
        return 1
    fi
}