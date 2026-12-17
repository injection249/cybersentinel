#!/usr/bin/env bash
level_10_main() {
    echo -e "${CYAN}Level 10: Ethical Hacking Challenge"
    echo "This is level 10 of the CyberSentinel academy."
    read -rp "Enter the flag for level 10: " flag
    if [[ "$flag" == "CS{LEVEL_10_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
