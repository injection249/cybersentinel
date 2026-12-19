#!/usr/bin/env bash
# Level 20: Binary Analysis - XOR Decryption
# Mission: Decrypt using XOR operation with a key

level_20_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 20: Binary Analysis - XOR Decryption${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Decrypt an XOR-encrypted flag with a single-byte key"
    echo -e "${WHITER}Hint:${NC} XOR each byte with the key to recover original"
    echo -e "${WHITE}Command:${NC} printf '\\x41\\x42\\x43' | xxd"
    echo -e "${WHITE}XOR with key to find hidden message${NC}"
    echo ""
    echo -e "${WHITE}Hex encrypted data provided${NC}"
    read -rp "Enter 'hint' for help or attempt XOR decryption: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: XOR decryption uses a single-byte key${NC}"
        echo -e "${WHITE}Command: Use printf and xxd to examine XOR'd bytes${NC}"
        read -rp "Enter decrypted text or type 'xor' to try: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_20_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 20 Complete! XOR decryption flag:${NC} CS{LEVEL_20_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}XOR decryption incorrect${NC}"
        echo -e "${WHITE}Hint: XOR each byte with the key to recover original${NC}"
        return 1
    fi
}