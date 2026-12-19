#!/usr/bin/env bash
# Level 35: Cryptography - Hash Cracking
# Mission: Crack a password hash using common tools

level_35_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 35: Cryptography - Hash Cracking${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Crack a password hash using hashcat or similar tools"
    echo -e "${WHITE}Hint:${NC} Use hashcat to crack common password hashes"
    echo -e "${WHITE}Command:${NC} hashcat -m 0 hash.txt wordlist.txt"
    echo -e "${WHITER}Hint:${NC} Try common passwords like 'password' or '123456'"
    echo ""
    echo -e "${WHITE}Crack hash: ${YELLOW}hashcat -m 0 hash.txt wordlist.txt${NC}"
    read -rp "Enter cracked password or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Try common passwords like 'password'${NC}"
        echo -e "${WHITE}Command: hashcat -m 0 hash.txt wordlist.txt${NC}"
        read -rp "Enter cracked password: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_35_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 35 Complete! Hash cracking flag:${NC} CS{LEVEL_35_COMPLETED}"
        return 0
    else
        echo -e "${Y.Hash cracking failed${NC}"
        echo -e "${WHITE}Hint: Try common passwords like 'password'${NC}"
        return 1
    fi
}
