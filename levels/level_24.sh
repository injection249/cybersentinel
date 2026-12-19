#!/usr/bin/env bash
# Level 24: Privilege Escalation - Sudo Access
# Mission: Use sudo to access restricted files

level_24_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 24: Privilege Escalation${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Use sudo to access restricted system files"
    echo -e "${WHITER}Hint:${NC} Try using 'sudo' to read /etc/shadow or restricted files"
    echo -e "${WHITE}Command:${NC} sudo cat /etc/hostname 2>/dev/null || echo 'Access denied'"
    echo -e "${WHITE}Look for files only root can read${NC}"
    echo ""
    echo -e "${WHITE}Try sudo on restricted files${NC}"
    read -rp "Enter 'hint' for help or attempt sudo: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use 'sudo' to run commands as root${NC}"
        echo -e "${WHITE}Command: sudo cat /etc/hostname${NC}"
        read -rp "Enter result or type 'try' to attempt: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_24_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 24 Complete! Privilege escalation flag:${NC} CS{LEVEL_24_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}Privilege escalation failed${NC}"
        echo -e "${WHITE}Hint: Use 'sudo' to access restricted files${NC}"
        return 1
    fi
}
