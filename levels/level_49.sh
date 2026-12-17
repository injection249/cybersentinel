#!/usr/bin/env bash
level_49_main() {
    echo -e "${CYAN}Level 49: Ethical Hacking Challenge"
    echo "This is level 49 of the CyberSentinel academy."
    read -rp "Enter the flag for level 49: " flag
    if [[ "$flag" == "CS{LEVEL_49_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
