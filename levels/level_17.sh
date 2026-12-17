#!/usr/bin/env bash
level_17_main() {
    echo -e "${CYAN}Level 17: Ethical Hacking Challenge"
    echo "This is level 17 of the CyberSentinel academy."
    read -rp "Enter the flag for level 17: " flag
    if [[ "$flag" == "CS{LEVEL_17_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
