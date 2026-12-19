#!/usr/bin/env bash
# Level 32: System Administration - User Creation
# Mission: Create a new user and search their home directory

level_32_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 32: System Administration - User Creation${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Create a new user and search their home directory"
    echo -e "${WHITE}Hint:${NC} Use 'useradd -m' to create a user with home directory"
    echo -e "${WHITE}Command:${NC} useradd -m testuser"
    echo -e "${WHITER}Hint:${NC} List the home directory contents"
    echo ""
    echo -e "${WHITE}Create user: ${YELLOW}useradd -m testuser${NC}"
    read -rp "Enter result or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use 'useradd -m' to create user${NC}"
        echo -e "${WHITE}Command: useradd -m testuser${NC}"
        read -rp "Enter result: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_32_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 32 Complete! User creation flag:${NC} CS{LEVEL_32_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}User creation failed${NC}"
        echo -e "${WHITE}Hint: Use 'useradd -m'${NC}"
        return 1
    fi
}
