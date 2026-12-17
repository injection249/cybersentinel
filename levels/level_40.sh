#!/usr/bin/env bash
level_40_main() {
    echo -e "${CYAN}Level 40: Ethical Hacking Challenge"
    echo "This is level 40 of the CyberSentinel academy."
    read -rp "Enter the flag for level 40: " flag
    if [[ "$flag" == "CS{LEVEL_40_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
