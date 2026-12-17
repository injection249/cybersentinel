#!/usr/bin/env bash
level_41_main() {
    echo -e "${CYAN}Level 41: Ethical Hacking Challenge"
    echo "This is level 41 of the CyberSentinel academy."
    read -rp "Enter the flag for level 41: " flag
    if [[ "$flag" == "CS{LEVEL_41_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
