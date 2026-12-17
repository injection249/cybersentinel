#!/usr/bin/env bash
level_18_main() {
    echo -e "${CYAN}Level 18: Ethical Hacking Challenge"
    echo "This is level 18 of the CyberSentinel academy."
    read -rp "Enter the flag for level 18: " flag
    if [[ "$flag" == "CS{LEVEL_18_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
