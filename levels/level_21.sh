#!/usr/bin/env bash
# Level 21: Network - IP Address Detection
# Mission: Detect and identify IP addresses on the local network

level_21_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 21: Network - IP Detection${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Detect IP addresses on the local network"
    echo -e "${WHITER}Hint:${NC} Use 'ifconfig' or 'ip addr' to view network interfaces"
    echo -e "${WHITE}Command:${NC} ifconfig | grep 'inet' | grep -v '127.0.0.1'"
    echo -e "${WHITE}Look for your local IP address${NC}"
    echo ""
    echo -e "${WHITE}Detect IP: ifconfig${NC}"
    read -rp "Enter IP address found or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use 'ifconfig' or 'ip addr' to see network interfaces${NC}"
        echo -e "${WHITE}Command: ifconfig${NC}"
        read -rp "Enter IP or type 'ip' to show: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_21_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 21 Complete! IP detection flag:${NC} CS{LEVEL_21_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}IP not detected or incorrect${NC}"
        echo -e "${WHITE}Hint: Use 'ifconfig' or 'ip addr'${NC}"
        return 1
    fi
}
