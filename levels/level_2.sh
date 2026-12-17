#!/usr/bin/env bash
level_2_main() {
    echo -e "${CYAN}Level 2: Ethical Hacking Challenge"
    echo "This is level 2 of the CyberSentinel academy."
    read -rp "Enter the flag for level 2: " flag
    if [[ "$flag" == "CS{LEVEL_2_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
