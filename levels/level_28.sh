#!/usr/bin/env bash
# Level 28: Binary Analysis - XOR Decryption
# Mission: Decrypt a single-byte XOR encrypted message

level_28_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 28: Binary Analysis - XOR Decryption${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Decrypt the XOR-encrypted message using a single-byte key"
    echo -e "${WHITE}Hint:${NC} XOR each byte with a key value between 0-255"
    echo -e "${WHITE}Command:${NC} echo '0x4a4f4f4b' | xxd -r -p"
    echo -e "${WHITER}Hint:${NC} Try XOR keys from 1 to 255"
    echo ""
    echo -e "${WHITE}XOR encrypted: ${YELLOW}0x4a4f4f4b${NC}"
    read -rp "Enter decrypted message or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Try XOR keys from 1 to 255${NC}"
        echo -e "${WHITE}Command: for key in $(seq 1 255); do echo -n \"\\x$(printf %02x $key)\"; done${NC}"
        read -rp "Enter decrypted message: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_28_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 28 Complete! XOR decryption flag:${NC} CS{LEVEL_28_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}Incorrect XOR key${NC}"
        echo -e "${WHITE}Hint: Try XOR keys from 1 to 255${NC}"
        return 1
    fi
}
