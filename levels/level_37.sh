#!/usr/bin/env bash
# Level 37: Binary Analysis - Hex Editor
# Mission: Examine and modify binary files using hexdump/xxd

level_37_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 37: Binary Analysis - Hex Editor${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Examine and modify binary files using hexdump/xxd"
    echo -e "${WHITE}Hint:${NC} Use 'xxd' to view hex dump of binary files"
    echo -e "${WHITE}Command:${NC} xxd example.bin"
    echo -e "${WHITER}Hint:${NC} Look for patterns in the hex output"
    echo ""
    echo -e "${WHITE}Hex dump: ${YELLOW}xxd example.bin${NC}"
    read -rp "Enter finding or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use 'xxd' to view hex dumps${NC}"
        echo -e "${WHITE}Command: xxd example.bin${NC}"
        read -rp "Enter finding: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_37_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 37 Complete! Hex analysis flag:${NC} CS{LEVEL_37_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}No hex patterns found${NC}"
        echo -e "${WHITE}Hint: Use 'xxd' to view hex${NC}"
        return 1
    fi
}
