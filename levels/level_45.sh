#!/usr/bin/env bash
# Level 45: Cryptography - RSA Signature Verification
# Mission: Verify RSA digital signatures

level_45_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 45: Cryptography - RSA Signature${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Verify RSA digital signatures"
    echo -e "${WHITE}Hint:${NC} Use 'openssl' to verify RSA signatures"
    echo -e "${WHITE}Command:${NC} openssl dgst -verify key.pem -signature sig.bin file.txt"
    echo -e "${WHITER}Hint:${NC} Check the signature against the public key"
    echo ""
    echo -e "${WHITE}Verify signature: ${YELLOW}openssl dgst -verify key.pem -signature sig.bin file.txt${NC}"
    read -rp "Enter result or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use 'openssl' to verify RSA signatures${NC}"
        echo -e "${WHITE}Command: openssl dgst -verify key.pem -signature sig.bin file.txt${NC}"
        read -rp "Enter result: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_45_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 45 Complete! RSA signature flag:${NC} CS{LEVEL_45_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}Signature verification failed${NC}"
        echo -e "${WHITE}Hint: Use 'openssl dgst'${NC}"
        return 1
    fi
}
