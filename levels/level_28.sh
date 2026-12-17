#!/usr/bin/env bash
level_28_main() {
    echo -e "${CYAN}Level 28: Ethical Hacking Challenge"
    echo "This is level 28 of the CyberSentinel academy."
    read -rp "Enter the flag for level 28: " flag
    if [[ "$flag" == "CS{LEVEL_28_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
