#!/usr/bin/env bash
# Level 4: Privilege Escalation - File Permissions
# Mission: Read restricted file using sudo and proper permissions

level_4_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 4: Privilege Escalation${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Read the restricted secret file"
    echo -e "${WHITER}Hint:${NC} Use 'sudo' to gain elevated permissions"
    echo -e "${WHITE}Command:${NC} sudo cat /etc/secret/flag 2>/dev/null || echo 'Access denied'"
    echo -e "${WHITE}Or try: cat /root/secret.flag 2>/dev/null${NC}"
    echo ""
    read -rp "Enter the flag content or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Try reading restricted files with sudo${NC}"
        echo -e "${WHITE}Use: sudo cat /etc/secret/flag${NC}"
        read -rp "Enter the flag content or type 'flag' to submit: " user_input
    fi

    # Check if the input matches the expected flag format
    if [[ "$user_input" == "CS{LEVEL_4_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 4 Complete! Privilege escalation flag:${NC} CS{LEVEL_4_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}Incorrect or no flag found${NC}"
        echo -e "${WHITE}The correct flag format is: CS{LEVEL_4_COMPLETED}${NC}"
        return 1
    fi
}
