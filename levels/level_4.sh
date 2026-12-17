#!/usr/bin/env bash
level_4_main() {
    echo -e "${CYAN}Level 4: Ethical Hacking Challenge"
    echo "This is level 4 of the CyberSentinel academy."
    read -rp "Enter the flag for level 4: " flag
    if [[ "$flag" == "CS{LEVEL_4_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
