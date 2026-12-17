#!/usr/bin/env bash
level_33_main() {
    echo -e "${CYAN}Level 33: Ethical Hacking Challenge"
    echo "This is level 33 of the CyberSentinel academy."
    read -rp "Enter the flag for level 33: " flag
    if [[ "$flag" == "CS{LEVEL_33_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
