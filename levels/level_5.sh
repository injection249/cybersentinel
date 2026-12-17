#!/usr/bin/env bash
level_5_main() {
    echo -e "${CYAN}Level 5: Ethical Hacking Challenge"
    echo "This is level 5 of the CyberSentinel academy."
    read -rp "Enter the flag for level 5: " flag
    if [[ "$flag" == "CS{LEVEL_5_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
