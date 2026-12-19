#!/usr/bin/env bash
# Level 18: Network - Port Scanning
# Mission: Scan for open ports on a target host

level_18_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 18: Network - Port Scanning${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Scan for open ports using netstat or ss"
    echo -e "${WHITER}Hint:${NC} Use 'ss' or 'netstat' to list listening ports"
    echo -e "${WHITE}Command:${NC} ss -tlnp"
    echo -e "${WHITE}Look for listening ports on common services${NC}"
    echo ""
    echo -e "${WHITE}Scan with: ss -tlnp${NC}"
    read -rp "Enter open ports or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use 'ss -tlnp' to show listening TCP ports${NC}"
        echo -e "${WHITE}Command: ss -tlnp${NC}"
        read -rp "Enter open ports or type 'scan' to scan: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_18_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 18 Complete! Port scanning flag:${NC} CS{LEVEL_18_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}No open ports found or incorrect output${NC}"
        echo -e "${WHITE}Hint: Use 'ss -tlnp' to find listening ports${NC}"
        return 1
    fi
}