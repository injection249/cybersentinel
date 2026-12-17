#!/usr/bin/env bash
level_8_main() {
    echo -e "${CYAN}Level 8: Ethical Hacking Challenge"
    echo "This is level 8 of the CyberSentinel academy."
    read -rp "Enter the flag for level 8: " flag
    if [[ "$flag" == "CS{LEVEL_8_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
