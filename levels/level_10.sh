#!/usr/bin/env bash
# Level 10: Filesystem - Symlink Hunt
# Mission: Follow symlinks to find the hidden flag

level_10_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 10: Filesystem - Symlink Hunt${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Follow symbolic links to find the flag"
    echo -e "${WHITER}Hint:${NC} Use 'find' with -type l to find symlinks"
    echo -e "${WHITE}Command:${NC} find / -type l 2>/dev/null | head -10"
    echo -e "${WHITE}Look for broken or hidden symlinks${NC}"
    echo ""
    read -rp "Enter symlink path or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Find symbolic links system-wide${NC}"
        echo -e "${WHITE}Use: find / -type l 2>/dev/null${NC}"
        read -rp "Enter symlink path or type 'flag' to submit: " user_input
    fi

    # Check if following the path leads to the flag
    if [[ -L "$user_input" ]]; then
        target=$(readlink -f "$user_input" 2>/dev/null)
        if [[ -f "$target" ]] && grep -q "CS{LEVEL_10_COMPLETED}" "$target" 2>/dev/null; then
            echo -e "${GREEN}🎉 Level 10 Complete! Symlink flag:${NC} CS{LEVEL_10_COMPLETED}"
            return 0
        fi
    fi
    echo -e "${YELLOW}No valid symlink or flag found${NC}"
    echo -e "${WHITE}Hint: Use 'find / -type l' to locate symlinks${NC}"
    return 1
}
