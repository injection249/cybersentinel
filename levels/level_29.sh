#!/usr/bin/env bash
# Level 29: Forensics - File Recovery from Disk Image
# Mission: Recover hidden strings from a disk image

level_29_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 29: Forensics - File Recovery${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Recover hidden strings from a disk image file"
    echo -e "${WHITE}Hint:${NC} Use 'strings' to extract printable text from binary data"
    echo -e "${WHITE}Command:${NC} strings disk.img"
    echo -e "${WHITER}Hint:${NC} Look for flags or clues in the extracted strings"
    echo ""
    echo -e "${WHITE}Recover strings: ${YELLOW}strings disk.img${NC}"
    read -rp "Enter recovered flag or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use 'strings' to extract text from binary files${NC}"
        echo -e "${WHITE}Command: strings disk.img${NC}"
        read -rp "Enter recovered flag: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_29_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 29 Complete! File recovery flag:${NC} CS{LEVEL_29_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}No flag found${NC}"
        echo -e "${WHITE}Hint: Use 'strings' to extract text from binary files${NC}"
        return 1
    fi
}
