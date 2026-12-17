#!/usr/bin/env bash
level_45_main() {
    echo -e "${CYAN}Level 45: Ethical Hacking Challenge"
    echo "This is level 45 of the CyberSentinel academy."
    read -rp "Enter the flag for level 45: " flag
    if [[ "$flag" == "CS{LEVEL_45_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
