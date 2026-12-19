#!/usr/bin/env bash
# Level 22: Network - MAC Address Discovery
# Mission: Discover MAC addresses on the local network

level_22_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 22: Network - MAC Discovery${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Discover MAC addresses on the local network"
    echo -e "${WHITER}Hint:${NC} Use 'arp -a' to find MAC addresses of nearby devices"
    echo -e "${WHITE}Command:${NC} arp -a"
    echo -e "${WHITE}Look for hardware (MAC) addresses${NC}"
    echo ""
    echo -e "${WHITE}Discover MAC: arp -a${NC}"
    read -rp "Enter MAC address found or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use 'arp -a' to discover MAC addresses${NC}"
        echo -e "${WHITE}Command: arp -a${NC}"
        read -rp "Enter MAC or type 'arp' to discover: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_22_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 22 Complete! MAC discovery flag:${NC} CS{LEVEL_22_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}MAC address not found or incorrect${NC}"
        echo -e "${WHITE}Hint: Use 'arp -a' to discover MAC addresses${NC}"
        return 1
    fi
}
