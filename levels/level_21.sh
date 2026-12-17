#!/usr/bin/env bash
level_21_main() {
    echo -e "${CYAN}Level 21: Ethical Hacking Challenge"
    echo "This is level 21 of the CyberSentinel academy."
    read -rp "Enter the flag for level 21: " flag
    if [[ "$flag" == "CS{LEVEL_21_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
