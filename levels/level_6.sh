#!/usr/bin/env bash
level_6_main() {
    echo -e "${CYAN}Level 6: Ethical Hacking Challenge"
    echo "This is level 6 of the CyberSentinel academy."
    read -rp "Enter the flag for level 6: " flag
    if [[ "$flag" == "CS{LEVEL_6_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
