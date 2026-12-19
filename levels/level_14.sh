#!/usr/bin/env bash
# Level 14: Binary Analysis - Hex Pattern Searching
# Mission: Search for hex patterns in binary files

level_14_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 14: Binary Analysis - Hex Patterns${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Search for hex patterns in a binary file"
    echo -e "${WHITER}Hint:${NC} Use 'xxd' to examine binary and grep for patterns"
    echo -e "${WHITE}Command:${NC} xxd sample.bin | grep -i '414243'"
    echo -e "${WHITE}Look for ASCII 'ABC' in hex dump${NC}"
    echo ""
    echo -e "${WHITE}Test hex pattern:${NC} 414243 = 'ABC'"
    echo ""
    read -rp "Enter found pattern or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use xxd to examine binary files${NC}"
        echo -e "${WHITE}Command: xxd sample.bin | head -20${NC}"
        echo -e "${WHITE}Search: grep for hex patterns like 414243${NC}"
        read -rp "Enter found pattern or type 'search' to search: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_14_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 14 Complete! Hex pattern flag:${NC} CS{LEVEL_14_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}Pattern not found${NC}"
        echo -e "${WHITE}Hint: Use xxd and grep to search binary files${NC}"
        return 1
    fi
}