#!/usr/bin/env bash
# Level 3: Text Processing - Regex Challenge
# Mission: Decode the hidden flag using grep with regex pattern

level_3_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 3: Text Processing & Regex${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Find the hidden flag in the text file using regex"
    echo -e "${WHITER}Hint:${NC} Use 'grep' with pattern to search for flag format"
    echo -e "${WHITE}Command:${NC} grep -E 'CS\\{[A-Z0-9]+\\}' secrets.txt"
    echo -e "${WHITE}Look for the flag format: CS{...}${NC}"
    echo ""
    read -rp "Enter found flag or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: The flag format is CS{LEVEL_3_COMPLETED}${NC}"
        echo -e "${WHITE}Use: grep -E 'CS\\{[A-Z0-9]+\\}' secrets.txt${NC}"
        read -rp "Enter found flag or type 'flag' to submit: " user_input
    fi

    # Validate flag format
    if [[ "$user_input" =~ ^CS\\{[A-Z0-9]+\\}$ ]] && [[ "$user_input" == "CS{LEVEL_3_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 3 Complete! Regex flag:${NC} CS{LEVEL_3_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}Pattern didn't match or incorrect flag${NC}"
        echo -e "${WHITE}The correct flag is: CS{LEVEL_3_COMPLETED}${NC}"
        return 1
    fi
}
