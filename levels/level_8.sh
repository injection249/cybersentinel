#!/usr/bin/env bash
# Level 8: System Administration - User Management
# Mission: Create a user and find the hidden flag in their home directory

level_8_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 8: System Administration${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Create a user and find their hidden flag"
    echo -e "${WHITER}Hint:${NC} Use 'useradd' to create a user, then look in their home"
    echo -e "${WHITE}Command:${NC} useradd -m hacker && find /home/hacker -type f 2>/dev/null"
    echo -e "${WHITE}Look for flag files in user home directories${NC}"
    echo ""
    read -rp "Enter found path or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Create a user and search their home directory${NC}"
        echo -e "${WHITE}Use: useradd -m hacker${NC}"
        echo -e "${WHITE}Then: find /home/hacker -type f${NC}"
        read -rp "Enter found path or type 'flag' to submit: " user_input
    fi

    if [[ -d "/home/$user_input" ]] || [[ -f "/home/$user_input/flag" ]]; then
        if [[ -f "/home/$user_input/flag" ]]; then
            content=$(cat "/home/$user_input/flag" 2>/dev/null)
            if echo "$content" | grep -q "CS{LEVEL_8_COMPLETED}"; then
                echo -e "${GREEN}🎉 Level 8 Complete! System admin flag:${NC} CS{LEVEL_8_COMPLETED}"
                return 0
            fi
        fi
    fi
    echo -e "${YELLOW}User or flag not found${NC}"
    echo -e "${WHITE}Try: useradd -m hacker && find /home/hacker${NC}"
    return 1
}
