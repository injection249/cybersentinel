#!/usr/bin/env bash
# Level 30: Network - IP Address Detection
# Mission: Detect and extract IP addresses from network interfaces

level_30_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 30: Network - IP Address Detection${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Detect and extract IP addresses from network interfaces"
    echo -e "${WHITE}Hint:${NC} Use 'ifconfig' or 'ip addr' to view network interfaces"
    echo -e "${WHITE}Command:${NC} ifconfig | grep 'inet'"
    echo -e "${WHITER}Hint:${NC} Look for the inet address in the output"
    echo ""
    echo -e "${WHITE}Detect IP: ${YELLOW}ifconfig | grep 'inet'${NC}"
    read -rp "Enter IP address or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use 'ifconfig | grep'${NC}"
        echo -e "${WHITE}Command: ifconfig | grep 'inet'${NC}"
        read -rp "Enter IP address: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_30_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 30 Complete! IP detection flag:${NC} CS{LEVEL_30_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}IP not found${NC}"
        echo -e "${WHITE}Hint: Use 'ifconfig | grep'${NC}"
        return 1
    fi
}
