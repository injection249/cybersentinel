#!/usr/bin/env bash
level_15_main() {
    echo -e "${CYAN}Level 15: Ethical Hacking Challenge"
    echo "This is level 15 of the CyberSentinel academy."
    read -rp "Enter the flag for level 15: " flag
    if [[ "$flag" == "CS{LEVEL_15_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
