#!/usr/bin/env bash
level_24_main() {
    echo -e "${CYAN}Level 24: Ethical Hacking Challenge"
    echo "This is level 24 of the CyberSentinel academy."
    read -rp "Enter the flag for level 24: " flag
    if [[ "$flag" == "CS{LEVEL_24_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
