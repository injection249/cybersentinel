#!/usr/bin/env bash
# Level 42: Binary Analysis - File Search
# Mission: Search for specific patterns in binary files

level_42_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 42: Binary Analysis - File Search${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Search for specific patterns in binary files using grep"
    echo -e "${WHITE}Hint:${NC} Use 'grep -a' to search binary files for patterns"
    echo -e "${WHITE}Command:${NC} grep -a 'pattern' file.bin"
    echo -e "${WHITER}Hint:${NC} Look for the pattern in hex output"
    echo ""
    echo -e "${WHITE}Search binary: ${YELLOW}grep -a 'pattern' file.bin${NC}"
    read -rp "Enter result or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use 'grep -a' to search binary files${NC}"
        echo -e "${WHITE}Command: grep -a 'pattern' file.bin${NC}"
        read -rp "Enter result: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_42_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 42 Complete! Binary search flag:${NC} CS{LEVEL_42_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}Pattern not found${NC}"
        echo -e "${WHITE}Hint: Use 'grep -a' to search binary files${NC}"
        return 1
    fi
}
