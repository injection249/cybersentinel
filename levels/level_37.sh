#!/usr/bin/env bash
level_37_main() {
    echo -e "${CYAN}Level 37: Ethical Hacking Challenge"
    echo "This is level 37 of the CyberSentinel academy."
    read -rp "Enter the flag for level 37: " flag
    if [[ "$flag" == "CS{LEVEL_37_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
