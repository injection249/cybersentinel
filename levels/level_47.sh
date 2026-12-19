#!/usr/bin/env bash
# Level 47: Network - Wireless Detection
# Mission: Detect wireless networks and their properties

level_47_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 47: Network - Wireless Detection${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Detect wireless networks using available tools"
    echo -e "${WHITE}Hint:${NC} Use wireless tools to scan for networks"
    echo -e "${WHITE}Command:${NC} iwconfig 2>/dev/null || echo 'No wireless interface'"
    echo -e "${WHITER}Hint:${NC} Look for ESSID and encryption status"
    echo ""
    echo -e "${WHITE}Detect wireless: ${YELLOW}iwconfig 2>/dev/null${NC}"
    read -rp "Enter network info or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use 'iwconfig' to detect wireless${NC}"
        echo -e "${WHITE}Command: iwconfig 2>/dev/null${NC}"
        read -rp "Enter network info: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_47_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 47 Complete! Wireless detection flag:${NC} CS{LEVEL_47_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}Wireless info not found${NC}"
        echo -e "${WHITE}Hint: Use 'iwconfig'${NC}"
        return 1
    fi
}
