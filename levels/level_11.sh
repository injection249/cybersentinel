#!/usr/bin/env bash
# Level 11: Text Processing - Base64 Decode
# Mission: Decode the Base64 encrypted flag

level_11_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 11: Text Processing - Base64${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Decode the Base64 encrypted flag"
    echo -e "${WHITER}Hint:${NC} Use 'base64 -d' to decode"
    echo -e "${WHITE}Command:${NC} echo 'Q1M{...}' | base64 -d"
    echo -e "${WHITE}The encrypted flag is: Q1M{encoded_text_here}${NC}"
    echo ""
    read -rp "Enter decoded flag or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use base64 -d to decode${NC}"
        echo -e "${WHITE}Use: echo 'ENCRYPTED_TEXT' | base64 -d${NC}"
        read -rp "Enter decoded flag or type 'flag' to submit: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_11_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 11 Complete! Base64 flag:${NC} CS{LEVEL_11_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}Invalid Base64 decode${NC}"
        echo -e "${WHITE}Hint: Use 'base64 -d' command${NC}"
        return 1
    fi
}
