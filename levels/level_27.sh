#!/usr/bin/env bash
# Level 27: Cryptography - Vigenere Cipher
# Mission: Decrypt a Vigenere cipher with a given keyword

level_27_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 27: Cryptography - Vigenere Cipher${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Decrypt the Vigenere cipher using the keyword 'secret'"
    echo -e "${WHITE}Hint:${NC} Use the Vigenere cipher decryption method"
    echo -e "${WHITE}Command:${NC} echo 'RIJVS UYVJN' | tr 'A-Z' 'A-Z' | tr 'A-Z' 'A-Z'"
    echo -e "${WHITER}Hint:${NC} The keyword is 'secret'"
    echo ""
    echo -e "${WHITE}Decrypt: ${YELLOW}RIJVS UYVJN${NC} with keyword 'secret'"
    read -rp "Enter decrypted message or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: The keyword is 'secret'${NC}"
        echo -e "${WHITE}Command: echo 'RIJVS UYVJN' | tr 'A-Z' 'A-Z'${NC}"
        read -rp "Enter decrypted message: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_27_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 27 Complete! Vigenere cipher flag:${NC} CS{LEVEL_27_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}Incorrect decryption${NC}"
        echo -e "${WHITE}Hint: The keyword is 'secret'${NC}"
        return 1
    fi
}
