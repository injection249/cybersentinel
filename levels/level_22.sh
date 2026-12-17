#!/usr/bin/env bash
level_22_main() {
    echo -e "${CYAN}Level 22: Ethical Hacking Challenge"
    echo "This is level 22 of the CyberSentinel academy."
    read -rp "Enter the flag for level 22: " flag
    if [[ "$flag" == "CS{LEVEL_22_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
