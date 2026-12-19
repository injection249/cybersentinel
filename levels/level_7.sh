#!/usr/bin/env bash
# Level 7: Binary Analysis - Hex Editor
# Mission: Find the flag in binary file by searching hex patterns

level_7_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 7: Binary Analysis - Hex${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Search for the flag in a binary file using hex patterns"
    echo -e "${WHITER}Hint:${NC} Use 'xxd' or 'hexdump' to examine binary content"
    echo -e "${WHITE}Command:${NC} xxd level7_data.bin | grep -i 'CS{'"
    echo -e "${WHITE}Look for ASCII text embedded in binary${NC}"
    echo ""
    read -rp "Enter found flag or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Search for 'CS{' in binary using xxd${NC}"
        echo -e "${WHITE}Use: xxd level7_data.bin | grep -i 'CS{'${NC}"
        read -rp "Enter found flag or type 'flag' to submit: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_7_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 7 Complete! Binary analysis flag:${NC} CS{LEVEL_7_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}Flag not found in binary${NC}"
        echo -e "${WHITE}Hint: Use xxd to examine binary files${NC}"
        return 1
    fi
}
