#!/usr/bin/env bash
level_1_main() {
    echo -e "${CYAN}Level 1: Ethical Hacking Challenge"
    echo "This is level 1 of the CyberSentinel academy."
    read -rp "Enter the flag for level 1: " flag
    if [[ "$flag" == "CS{LEVEL_1_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
