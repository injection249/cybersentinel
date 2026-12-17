#!/usr/bin/env bash
level_32_main() {
    echo -e "${CYAN}Level 32: Ethical Hacking Challenge"
    echo "This is level 32 of the CyberSentinel academy."
    read -rp "Enter the flag for level 32: " flag
    if [[ "$flag" == "CS{LEVEL_32_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
