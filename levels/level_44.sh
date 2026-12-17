#!/usr/bin/env bash
level_44_main() {
    echo -e "${CYAN}Level 44: Ethical Hacking Challenge"
    echo "This is level 44 of the CyberSentinel academy."
    read -rp "Enter the flag for level 44: " flag
    if [[ "$flag" == "CS{LEVEL_44_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
