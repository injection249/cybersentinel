#!/usr/bin/env bash
level_48_main() {
    echo -e "${CYAN}Level 48: Ethical Hacking Challenge"
    echo "This is level 48 of the CyberSentinel academy."
    read -rp "Enter the flag for level 48: " flag
    if [[ "$flag" == "CS{LEVEL_48_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
