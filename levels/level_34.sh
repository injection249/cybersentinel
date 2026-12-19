#!/usr/bin/env bash
# Level 34: Text Processing - String Manipulation
# Mission: Manipulate strings using tr, cut, and other tools

level_34_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 34: Text Processing - String Manipulation${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Manipulate strings using tr, cut, and other tools"
    echo -e "${WHITE}Hint:${NC} Use 'tr' to delete or translate characters"
    echo -e "${WHITE}Command:${NC} echo 'hello world' | tr -d ' '"
    echo -e "${WHITER}Hint:${NC} Remove spaces from input"
    echo ""
    echo -e "${WHITE}Remove spaces: ${YELLOW}echo 'hello world' | tr -d ' '${NC}"
    read -rp "Enter result or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use 'tr -d' to delete characters${NC}"
        echo -e "${WHITE}Command: echo 'hello world' | tr -d ' '${NC}"
        read -rp "Enter result: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_34_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 34 Complete! String manipulation flag:${NC} CS{LEVEL_34_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}String manipulation failed${NC}"
        echo -e "${WHITE}Hint: Use 'tr -d' to delete characters${NC}"
        return 1
    fi
}
