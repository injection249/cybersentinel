#!/usr/bin/env bash
# Level 33: Network - Port Scanning
# Mission: Scan for open ports on localhost

level_33_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 33: Network - Port Scanning${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Scan for open ports on localhost"
    echo -e "${WHITE}Hint:${NC} Use 'ss' or 'netstat' to list open ports"
    echo -e "${WHITE}Command:${NC} ss -tlnp"
    echo -e "${WHITER}Hint:${NC} Look for listening ports"
    echo ""
    echo -e "${WHITE}Scan ports: ${YELLOW}ss -tlnp${NC}"
    read -rp "Enter open port or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use 'ss -tlnp'${NC}"
        echo -e "${WHITE}Command: ss -tlnp${NC}"
        read -rp "Enter open port: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_33_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 33 Complete! Port scanning flag:${NC} CS{LEVEL_33_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}No open ports found${NC}"
        echo -e "${WHITE}Hint: Use 'ss -tlnp'${NC}"
        return 1
    fi
}
