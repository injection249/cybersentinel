#!/usr/bin/env bash
# Level 40: Cryptography - Base64 Decode
# Mission: Decode a Base64 encoded message

level_40_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 40: Cryptography - Base64 Decode${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Decode a Base64 encoded message"
    echo -e "${WHITE}Hint:${NC} Use 'base64 -d' to decode Base64 data"
    echo -e "${WHITE}Command:${NC} echo 'SGVsbG8gV29ybGQ=' | base64 -d"
    echo -e "${WHITER}Hint:${NC} The decoded message is a greeting"
    echo ""
    echo -e "${WHITE}Decode: ${YELLOW}echo 'SGVsbG8gV29ybGQ=' | base64 -d${NC}"
    read -rp "Enter decoded message or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use 'base64 -d' to decode${NC}"
        echo -e "${WHITE}Command: echo 'SGVsbG8gV29ybGQ=' | base64 -d${NC}"
        read -rp "Enter decoded message: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_40_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 40 Complete! Base64 decode flag:${NC} CS{LEVEL_40_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}Base64 decode failed${NC}"
        echo -e "${WHITE}Hint: Use 'base64 -d'${NC}"
        return 1
    fi
}
