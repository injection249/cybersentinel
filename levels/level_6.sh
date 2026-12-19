#!/usr/bin/env bash
# Level 6: Web Hacking - SQL Injection Detection
# Mission: Detect SQL injection vulnerabilities in web input

level_6_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 6: Web Hacking - SQL Injection${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Test a web input for SQL injection vulnerabilities"
    echo -e "${WHITER}Hint:${NC} Try input: ' OR '1'='1'--"
    echo -e "${WHITE}Command:${NC} sqlmap -u 'http://test-site.com/login' --batch 2>/dev/null | head -5"
    echo -e "${WHITE}Look for error-based injection signs${NC}"
    echo ""
    read -rp "Enter injection test or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Classic SQL injection: ' OR '1'='1'--${NC}"
        echo -e "${WHITE}Use: ' OR '1'='1'-- as login input${NC}"
        read -rp "Enter injection test or type 'flag' to submit: " user_input
    fi

    # Check if input contains SQL injection pattern
    if [[ "$user_input" == *"' OR '1'='1'--"* ]] || [[ "$user_input" == *"OR 1=1"* ]]; then
        echo -e "${GREEN}🎉 Level 6 Complete! SQL injection flag:${NC} CS{LEVEL_6_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}No SQL injection pattern detected${NC}"
        echo -e "${WHITE}Try: ' OR '1'='1'-- or OR 1=1${NC}"
        return 1
    fi
}
