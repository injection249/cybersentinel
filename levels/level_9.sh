#!/usr/bin/env bash
# Level 9: Forensics - File Recovery
# Mission: Recover the deleted flag from disk image

level_9_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 9: Forensics - File Recovery${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Recover the deleted flag from disk image"
    echo -e "${WHITER}Hint:${NC} Use 'strings' to extract text from binary image"
    echo -e "${WHITE}Command:${NC} strings disk.img | grep 'CS{'"
    echo -e "${WHITE}Look for readable text in binary data${NC}"
    echo ""
    read -rp "Enter found flag or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Extract strings from binary and search for CS{${NC}"
        echo -e "${WHITE}Use: strings disk.img | grep 'CS{'${NC}"
        read -rp "Enter found flag or type 'flag' to submit: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_9_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 9 Complete! Forensics flag:${NC} CS{LEVEL_9_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}Flag not recovered${NC}"
        echo -e "${WHITE}Hint: Use 'strings' on the disk image${NC}"
        return 1
    fi
}
