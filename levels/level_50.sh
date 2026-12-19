#!/usr/bin/env bash
# Level 50: Comprehensive - Cybersecurity Final Challenge
# Mission: Complete the final CyberSentinel challenge covering multiple concepts

level_50_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 50: Comprehensive - Final Challenge${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Complete the final CyberSentinel challenge"
    echo -e "${WHITE}Hint:${NC} This is the final level - review all previous concepts"
    echo -e "${WHITE}Command:${NC} echo 'Congratulations on completing CyberSentinel!'"
    echo -e "${WHITER}Hint:${NC} All previous level concepts reviewed"
    echo ""
    echo -e "${WHITE}Final challenge: ${YELLOW}echo 'Congratulations on completing CyberSentinel!'${NC}"
    read -rp "Enter completion message or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: This is the final level - review all concepts${NC}"
        echo -e "${WHITE}Command: echo 'Congratulations on completing CyberSentinel!'${NC}"
        read -rp "Enter completion message: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_50_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 50 Complete! CyberSentinel Complete!${NC}"
        echo -e "${CYAN}========================================${NC}"
        echo -e "${CYAN}           CONGRATULATIONS!           ${NC}"
        echo -e "${CYAN}========================================${NC}"
        echo -e "${GREEN}You have completed all 50 levels of CyberSentinel!${NC}"
        echo -e "${GREEN}Flag: CS{LEVEL_50_COMPLETED}${NC}"
        echo -e "${CYAN}========================================${NC}"
        return 0
    else
        echo -e "${YELLOW}Final challenge not completed${NC}"
        echo -e "${WHITE}Hint: Enter 'CS{LEVEL_50_COMPLETED}'${NC}"
        return 1
    fi
}
