#!/usr/bin/env bash
# Level 13: Web Hacking - SQL Injection
# Mission: Detect SQL injection vulnerabilities in web requests

level_13_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 13: Web Hacking - SQL Injection${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Test a web page for SQL injection vulnerability"
    echo -e "${WHITER}Hint:${NC} Try injecting 'OR 1=1' or \"' OR '1'='1'--"
    echo -e "${WHITE}Command:${NC} curl -s 'http://example.com/page?id='\"\"
    echo -e "${WHITE}Look for SQL error messages in the response${NC}"
    echo ""
    echo -e "${WHITE}SQL injection payload to try:${NC} ' OR '1'='1'--"
    echo ""
    read -rp "Enter 'hint' for help or attempt injection: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use 'OR 1=1' to test for SQL injection${NC}"
        echo -e "${WHITE}Example: ' OR '1'='1'--${NC}"
        echo -e "${WHITE}Command: curl 'http://example.com/page?id='\"\' OR '1'='1'--\"${NC}"
        read -rp "Enter result or type 'try' to test: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_13_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 13 Complete! SQL injection flag:${NC} CS{LEVEL_13_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}SQL injection not detected${NC}"
        echo -e "${WHITE}Hint: Try 'OR 1=1' or \"' OR '1'='1'--\"${NC}"
        return 1
    fi
}