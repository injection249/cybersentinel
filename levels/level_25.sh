#!/usr/bin/env bash
# Level 25: Cryptography - Hash Cracking
# Mission: Crack a password hash to find the flag

level_25_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 25: Cryptography - Hash Cracking${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Crack a password hash to reveal the flag"
    echo -e "${WHITER}Hint:${NC} Use 'hashcat' or 'john' to crack the hash"
    echo -e "${WHITE}Command:${NC} echo 'hash_value' | hashcat -m 0 -a 0"
    echo -e "${WHITE}Look for common hash formats (MD5, SHA1)${NC}"
    echo ""
    echo -e "${WHITE}Crack hash: hashcat -m 0 hash.txt wordlist.txt${NC}"
    read -rp "Enter cracked password or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use hashcat or john to crack password hashes${NC}"
        echo -e "${WHITE}Command: hashcat -m 0 hash.txt wordlist.txt${NC}"
        read -rp "Enter cracked password or type 'crack' to attempt: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_25_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 25 Complete! Hash cracking flag:${NC} CS{LEVEL_25_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}Hash not cracked${NC}"
        echo -e "${WHITE}Hint: Use hashcat or john to crack the password hash${NC}"
        return 1
    fi
}
