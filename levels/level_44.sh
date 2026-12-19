#!/usr/bin/env bash
# Level 44: Network - Network Interface Configuration
# Mission: Configure and examine network interfaces

level_44_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 44: Network - Interface Configuration${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Configure and examine network interfaces"
    echo -e "${WHITE}Hint:${NC} Use 'ifconfig' or 'ip addr' to view interface settings"
    echo -e "${WHITE}Command:${NC} ifconfig"
    echo -e "${WHITER}Hint:${NC} Look for interface status and IP addresses"
    echo ""
    echo -e "${WHITE}Check interfaces: ${YELLOW}ifconfig${NC}"
    read -rp "Enter interface info or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use 'ifconfig'${NC}"
        echo -e "${WHITE}Command: ifconfig${NC}"
        read -rp "Enter interface info: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_44_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 44 Complete! Interface config flag:${NC} CS{LEVEL_44_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}Interface info not found${NC}"
        echo -e "${WHITE}Hint: Use 'ifconfig'${NC}"
        return 1
    fi
}
