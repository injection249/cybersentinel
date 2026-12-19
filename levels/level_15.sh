#!/usr/bin/env bash
# Level 15: System Administration - User Management
# Mission: Create a user and search their home directory for the flag

level_15_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 15: System Administration${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Create a system user and search their home directory"
    echo -e "${WHITER}Hint:${NC} Use 'useradd' to create a user and 'ls' to explore home dir"
    echo -e "${WHITE}Command:${NC} useradd -m sentinel_user && ls /home/sentinel_user/"
    echo -e "${WHITE}Look for hidden files with 'ls -a'${NC}"
    echo ""
    echo -e "${WHITE}Hint: Create user and explore their home directory${NC}"
    read -rp "Enter 'create_user' to start or 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use useradd -m to create a user with home directory${NC}"
        echo -e "${WHITE}Command: useradd -m testuser${NC}"
        echo -e "${WHITE}List files: ls /home/testuser/${NC}"
        read -rp "Enter command result or type 'create' to create user: " user_input
    fi

    if [[ "$user_input" == "create_user" ]]; then
        useradd -m flag_hunter 2>/dev/null
        echo -e "${WHITE}Home directory contents:${NC}"
        ls -la /home/flag_hunter/ 2>/dev/null || echo "User not found"
        read -rp "Enter found flag or type 'search' to search: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_15_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 15 Complete! System admin flag:${NC} CS{LEVEL_15_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}User not created or flag not found${NC}"
        echo -e "${WHITE}Hint: Use 'useradd -m' and 'ls -a' to explore${NC}"
        return 1
    fi
}