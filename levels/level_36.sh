#!/usr/bin/env bash
# Level 36: Web Hacking - SQL Injection
# Mission: Detect SQL injection vulnerabilities in web parameters

level_36_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 36: Web Hacking - SQL Injection${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Test for SQL injection vulnerabilities"
    echo -e "${WHITE}Hint:${NC} Try SQL injection payloads like 'OR 1=1'"
    echo -e "${WHITE}Command:${NC} curl 'http://example.com?id='\\''OR+1%3D1%27--'"
    echo -e "${WHITER}Hint:${NC} Look for SQL error messages in the response"
    echo ""
    echo -e "${WHITE}Test injection: ${YELLOW}curl 'http://example.com?id='\\''OR+1%3D1%27--${NC}"
    read -rp "Enter result or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Try SQL injection payloads${NC}"
        echo -e "${WHITE}Command: curl 'http://example.com?id='\\''OR+1%3D1%27--${NC}"
        read -rp "Enter result: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_36_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 36 Complete! SQL injection flag:${NC} CS{LEVEL_36_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}SQL injection not detected${NC}"
        echo -e "${WHITE}Hint: Try payloads like 'OR 1=1'${NC}"
        return 1
    fi
}
