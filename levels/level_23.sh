#!/usr/bin/env bash
# Level 23: Text Processing - String Manipulation
# Mission: Manipulate strings to reveal the hidden flag

level_23_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 23: Text Processing - Strings${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Use string manipulation to reveal the flag"
    echo -e "${WHITER}Hint:${NC} Use 'tr', 'cut', or 'sed' to transform text"
    echo -e "${WHITE}Command:${NC} echo 'FLAG_TEXT' | tr 'A-Z' 'a-z'"
    echo -e "${WHITE}Convert text case or extract substrings${NC}"
    echo ""
    echo -e "${WHITE}Manipulate strings with tr/cut${NC}"
    read -rp "Enter manipulated text or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use 'tr' to translate or 'cut' to extract portions${NC}"
        echo -e "${WHITE}Command: echo 'TEXT' | tr 'A-Z' 'a-z'${NC}"
        read -rp "Enter result or type 'transform' to transform: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_23_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 23 Complete! String manipulation flag:${NC} CS{LEVEL_23_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}Text manipulation incorrect${NC}"
        echo -e "${WHITE}Hint: Use 'tr' or 'cut' to manipulate text${NC}"
        return 1
    fi
}
