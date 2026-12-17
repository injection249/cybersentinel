#!/usr/bin/env bash
level_42_main() {
    echo -e "${CYAN}Level 42: Ethical Hacking Challenge"
    echo "This is level 42 of the CyberSentinel academy."
    read -rp "Enter the flag for level 42: " flag
    if [[ "$flag" == "CS{LEVEL_42_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
