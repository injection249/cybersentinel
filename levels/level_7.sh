#!/usr/bin/env bash
level_7_main() {
    echo -e "${CYAN}Level 7: Ethical Hacking Challenge"
    echo "This is level 7 of the CyberSentinel academy."
    read -rp "Enter the flag for level 7: " flag
    if [[ "$flag" == "CS{LEVEL_7_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
