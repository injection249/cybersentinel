#!/usr/bin/env bash
level_9_main() {
    echo -e "${CYAN}Level 9: Ethical Hacking Challenge"
    echo "This is level 9 of the CyberSentinel academy."
    read -rp "Enter the flag for level 9: " flag
    if [[ "$flag" == "CS{LEVEL_9_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
