#!/usr/bin/env bash
level_35_main() {
    echo -e "${CYAN}Level 35: Ethical Hacking Challenge"
    echo "This is level 35 of the CyberSentinel academy."
    read -rp "Enter the flag for level 35: " flag
    if [[ "$flag" == "CS{LEVEL_35_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
