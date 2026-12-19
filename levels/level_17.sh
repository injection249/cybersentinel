#!/usr/bin/env bash
# Level 17: Text Processing - Base64 Decode
# Mission: Decode a base64 encoded flag

level_17_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 17: Text Processing - Base64${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Decode a base64 encoded message to find the flag"
    echo -e "${WHITER}Hint:${NC} Use 'base64 -d' to decode the encoded text"
    echo -e "${WHITE}Command:${NC} echo 'Q0xJIGxldmUgS2V5T1xU' | base64 -d"
    echo -e "${WHITE}The encoded flag is: Q0xJIGxldmUgS2V5T1xU${NC}"
    echo ""
    echo -e "${WHITE}Decode using: base64 -d${NC}"
    read -rp "Enter decoded flag or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use base64 -d to decode base64 encoded text${NC}"
        echo -e "${WHITE}Command: echo 'Q0xJIGxldmUgS2V5T1xU' | base64 -d${NC}"
        read -rp "Enter decoded flag or type 'decode' to decode: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_17_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 17 Complete! Base64 flag:${NC} CS{LEVEL_17_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}Decoded text doesn't match flag${NC}"
        echo -e "${WHITE}Hint: Use 'base64 -d' to decode the provided text${NC}"
        return 1
    fi
}