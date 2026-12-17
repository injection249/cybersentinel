#!/usr/bin/env bash
level_38_main() {
    echo -e "${CYAN}Level 38: Ethical Hacking Challenge"
    echo "This is level 38 of the CyberSentinel academy."
    read -rp "Enter the flag for level 38: " flag
    if [[ "$flag" == "CS{LEVEL_38_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
