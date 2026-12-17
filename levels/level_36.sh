#!/usr/bin/env bash
level_36_main() {
    echo -e "${CYAN}Level 36: Ethical Hacking Challenge"
    echo "This is level 36 of the CyberSentinel academy."
    read -rp "Enter the flag for level 36: " flag
    if [[ "$flag" == "CS{LEVEL_36_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
