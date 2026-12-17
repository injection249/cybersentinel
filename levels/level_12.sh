#!/usr/bin/env bash
level_12_main() {
    echo -e "${CYAN}Level 12: Ethical Hacking Challenge"
    echo "This is level 12 of the CyberSentinel academy."
    read -rp "Enter the flag for level 12: " flag
    if [[ "$flag" == "CS{LEVEL_12_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
