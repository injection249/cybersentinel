#!/usr/bin/env bash
level_16_main() {
    echo -e "${CYAN}Level 16: Ethical Hacking Challenge"
    echo "This is level 16 of the CyberSentinel academy."
    read -rp "Enter the flag for level 16: " flag
    if [[ "$flag" == "CS{LEVEL_16_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
