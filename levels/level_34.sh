#!/usr/bin/env bash
level_34_main() {
    echo -e "${CYAN}Level 34: Ethical Hacking Challenge"
    echo "This is level 34 of the CyberSentinel academy."
    read -rp "Enter the flag for level 34: " flag
    if [[ "$flag" == "CS{LEVEL_34_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
