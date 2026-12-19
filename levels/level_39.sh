#!/usr/bin/env bash
# Level 39: Network - MAC Address Discovery
# Mission: Discover MAC addresses on the local network

level_39_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 39: Network - MAC Address Discovery${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Discover MAC addresses on the local network"
    echo -e "${WHITE}Hint:${NC} Use 'arp -a' to discover MAC addresses"
    echo -e "${WHITE}Command:${NC} arp -a"
    echo -e "${WHITER}Hint:${NC} Look for hardware addresses in the output"
    echo ""
    echo -e "${WHITE}Discover MAC: ${YELLOW}arp -a${NC}"
    read -rp "Enter MAC address or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use 'arp -a'${NC}"
        echo -e "${WHITE}Command: arp -a${NC}"
        read -rp "Enter MAC address: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_39_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 39 Complete! MAC discovery flag:${NC} CS{LEVEL_39_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}MAC addresses not found${NC}"
        echo -e "${WHITE}Hint: Use 'arp -a'${NC}"
        return 1
    fi
}
