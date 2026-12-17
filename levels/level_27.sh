#!/usr/bin/env bash
level_27_main() {
    echo -e "${CYAN}Level 27: Ethical Hacking Challenge"
    echo "This is level 27 of the CyberSentinel academy."
    read -rp "Enter the flag for level 27: " flag
    if [[ "$flag" == "CS{LEVEL_27_COMPLETED}" ]]; then
        return 0
    else
        echo -e "${RED}Incorrect!"
        return 1
    fi
}
