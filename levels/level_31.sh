#!/usr/bin/env bash
# Level 31: Privilege Escalation - Sudo Access
# Mission: Access restricted files using sudo

level_31_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 31: Privilege Escalation - Sudo Access${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Access restricted files using sudo"
    echo -e "${WHITE}Hint:${NC} Use 'sudo' to run commands with root privileges"
    echo -e "${WHITE}Command:${NC} sudo cat /etc/shadow"
    echo -e "${WHITER}Hint:${NC} Check if sudo access is available"
    echo ""
    echo -e "${WHITE}Try sudo: ${YELLOW}sudo cat /etc/shadow${NC}"
    read -rp "Enter result or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use 'sudo' to gain root access${NC}"
        echo -e "${WHITE}Command: sudo cat /etc/shadow${NC}"
        read -rp "Enter result: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_31_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 31 Complete! Privilege escalation flag:${NC} CS{LEVEL_31_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}Sudo access denied or no output${NC}"
        echo -e "${WHITE}Hint: Use 'sudo' to gain root access${NC}"
        return 1
    fi
}
