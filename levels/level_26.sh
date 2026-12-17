#!/usr/bin/env bash
level_26_main() {
    echo -e "${CYAN}Level 26: Ethical Hacking Challenge"
    echo "This is level 26 of the CyberSentinel academy."
    read -rp "Enter the flag for level 26: " flag
    if [[ "$flag" == "CS{LEVEL_26_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
