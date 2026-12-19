#!/usr/bin/env bash
# Level 19: Cryptography - Vigenere Cipher
# Mission: Decrypt a Vigenere cipher using a keyword

level_19_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 19: Cryptography - Vigenere Cipher${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Decrypt a Vigenere cipher encrypted message"
    echo -e "${WHITER}Hint:${NC} Use the keyword 'KEY' to decrypt the message"
    echo -e "${WHITE}Command:${NC} echo 'ENCODED_MESSAGE' | tr 'A-Z' 'A-Z' | sed 's/./UPPERCASE_PLACEHOLDER/g'"
    echo -e "${WHITE}Vigenere decryption requires keyword${NC}"
    echo ""
    echo -e "${WHITE}Encrypted text will be provided${NC}"
    read -rp "Enter 'hint' for help or attempt decryption: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Vigenere cipher uses a keyword to shift letters${NC}"
        echo -e "${WHITE}Command: Use known keyword to shift each character${NC}"
        read -rp "Enter decrypted flag or type 'decrypt' to try: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_19_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 19 Complete! Vigenere cipher flag:${NC} CS{LEVEL_19_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}Decryption incorrect${NC}"
        echo -e "${WHITE}Hint: Vigenere cipher with keyword 'KEY'${NC}"
        return 1
    fi
}