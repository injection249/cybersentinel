#!/usr/bin/env bash
level_23_main() {
    echo -e "${CYAN}Level 23: Ethical Hacking Challenge"
    echo "This is level 23 of the CyberSentinel academy."
    read -rp "Enter the flag for level 23: " flag
    if [[ "$flag" == "CS{LEVEL_23_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
