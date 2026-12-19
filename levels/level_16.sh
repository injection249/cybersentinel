#!/usr/bin/env bash
# Level 16: Forensics - Disk Image Analysis
# Mission: Recover data from a disk image using strings

level_16_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 16: Forensics - Disk Images${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Recover readable strings from a disk image"
    echo -e "${WHITER}Hint:${NC} Use 'strings' on a disk image file to find hidden data"
    echo -e "${WHITE}Command:${NC} strings disk.img | grep -i 'CS{'"
    echo -e "${WHITE}Look for flag format in raw disk data${NC}"
    echo ""
    echo -e "${WHITE}Recover strings: strings disk.img${NC}"
    read -rp "Enter found flag or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use strings to extract text from binary disk images${NC}"
        echo -e "${WHITE}Command: strings disk.img | grep 'CS{'${NC}"
        read -rp "Enter found flag or type 'extract' to extract: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_16_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 16 Complete! Forensics flag:${NC} CS{LEVEL_16_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}No flag strings found${NC}"
        echo -e "${WHITE}Hint: Use 'strings' on disk images to find hidden text${NC}"
        return 1
    fi
}