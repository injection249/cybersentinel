#!/usr/bin/env bash
level_31_main() {
    echo -e "${CYAN}Level 31: Ethical Hacking Challenge"
    echo "This is level 31 of the CyberSentinel academy."
    read -rp "Enter the flag for level 31: " flag
    if [[ "$flag" == "CS{LEVEL_31_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
