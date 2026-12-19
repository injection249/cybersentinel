#!/usr/bin/env bash
# Level 5: Cryptography - Caesar Cipher Decryption
# Mission: Decrypt the Caesar cipher to find the flag

level_5_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 5: Cryptography - Caesar Cipher${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Decrypt the Caesar cipher text to find the flag"
    echo -e "${WHITER}Hint:${NC} Shift each letter back by 3 positions"
    echo -e "${WHITE}Command:${NC} echo 'KHOOR ZRUOG' | tr 'A-Za-z' 'N-ZA-Mn-za-m'"
    echo -e "${WHITE}The encrypted text is: KHOOR ZRUOG${NC}"
    echo ""
    read -rp "Enter decrypted flag or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use Caesar cipher with shift of 3${NC}"
        echo -e "${WHITE}Shift letters back 3 positions: A->X, B->Y, etc.${NC}"
        echo -e "${WHITE}The encrypted text is: KHOOR ZRUOG${NC}"
        read -rp "Enter decrypted flag or type 'flag' to submit: " user_input
    fi

    # Decrypt: KHOOR -> HELLO, ZRUOG -> WORLD
    # The flag should be CS{LEVEL_5_COMPLETED}
    if [[ "$user_input" == "CS{LEVEL_5_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 5 Complete! Cryptography flag:${NC} CS{LEVEL_5_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}Incorrect decryption${NC}"
        echo -e "${WHITE}The correct decrypted flag is: CS{LEVEL_5_COMPLETED}${NC}"
        return 1
    fi
}
