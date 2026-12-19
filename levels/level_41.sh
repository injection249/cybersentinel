#!/usr/bin/env bash
# Level 41: Web Hacking - XSS Detection
# Mission: Detect Cross-Site Scripting vulnerabilities

level_41_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 41: Web Hacking - XSS Detection${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Test for Cross-Site Scripting vulnerabilities"
    echo -e "${WHITE}Hint:${NC} Try XSS payloads like '<script>alert(1)</script>'"
    echo -e "${WHITE}Command:${NC} curl 'http://example.com?name=%3Cscript%3Ealert(1)%3C/script%3E'"
    echo -e "${WHITER}Hint:${NC} Look for reflected script in the response"
    echo ""
    echo -e "${WHITE}Test XSS: ${YELLOW}curl 'http://example.com?name=%3Cscript%3Ealert(1)%3C/script%3E${NC}"
    read -rp "Enter result or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Try XSS payloads like '<script>alert(1)</script>'${NC}"
        echo -e "${WHITE}Command: curl 'http://example.com?name=%3Cscript%3Ealert(1)%3C/script%3E${NC}"
        read -rp "Enter result: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_41_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 41 Complete! XSS detection flag:${NC} CS{LEVEL_41_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}XSS vulnerability not detected${NC}"
        echo -e "${WHITE}Hint: Try payloads like '<script>alert(1)</script>'${NC}"
        return 1
    fi
}
