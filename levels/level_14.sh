#!/usr/bin/env bash
level_14_main() {
    echo -e "${CYAN}Level 14: Ethical Hacking Challenge"
    echo "This is level 14 of the CyberSentinel academy."
    read -rp "Enter the flag for level 14: " flag
    if [[ "$flag" == "CS{LEVEL_14_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
