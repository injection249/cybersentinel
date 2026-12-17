#!/usr/bin/env bash
level_25_main() {
    echo -e "${CYAN}Level 25: Ethical Hacking Challenge"
    echo "This is level 25 of the CyberSentinel academy."
    read -rp "Enter the flag for level 25: " flag
    if [[ "$flag" == "CS{LEVEL_25_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
