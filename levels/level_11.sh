#!/usr/bin/env bash
level_11_main() {
    echo -e "${CYAN}Level 11: Ethical Hacking Challenge"
    echo "This is level 11 of the CyberSentinel academy."
    read -rp "Enter the flag for level 11: " flag
    if [[ "$flag" == "CS{LEVEL_11_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
