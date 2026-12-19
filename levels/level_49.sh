#!/usr/bin/env bash
# Level 49: Forensics - Memory Analysis
# Mission: Analyze memory dump for hidden information

level_49_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 49: Forensics - Memory Analysis${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Analyze memory dump for hidden information"
    echo -e "${WHITE}Hint:${NC} Use 'strings' on memory dump files to extract data"
    echo -e "${WHITE}Command:${NC} strings memory.dump"
    echo -e "${WHITER}Hint:${NC} Look for flags or secrets in extracted strings"
    echo ""
    echo -e "${WHITE}Analyze memory: ${YELLOW}strings memory.dump${NC}"
    read -rp "Enter finding or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use 'strings' on dumps${NC}"
        echo -e "${WHITE}Command: strings memory.dump${NC}"
        read -rp "Enter finding: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_49_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 49 Complete! Memory analysis flag:${NC} CS{LEVEL_49_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}No findings${NC}"
        echo -e "${WHITE}Hint: Use 'strings' on memory dumps${NC}"
        return 1
    fi
}
