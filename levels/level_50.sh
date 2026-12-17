#!/usr/bin/env bash
level_50_main() {
    echo -e "${CYAN}Level 50: Ethical Hacking Challenge"
    echo "This is level 50 of the CyberSentinel academy."
    read -rp "Enter the flag for level 50: " flag
    if [[ "$flag" == "CS{LEVEL_50_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
