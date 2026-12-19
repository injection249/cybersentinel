#!/usr/bin/env bash
# Level 46: Web Hacking - Directory Traversal
# Mission: Test for directory traversal vulnerabilities

level_46_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 46: Web Hacking - Directory Traversal${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Test for directory traversal vulnerabilities"
    echo -e "${WHITE}Hint:${NC} Try path traversal payloads like '../etc/passwd'"
    echo -e "${WHITE}Command:${NC} curl 'http://example.com/file=../../etc/passwd'"
    echo -e "${WHITER}Hint:${NC} Look for system file contents in the response"
    echo ""
    echo -e "${WHITE}Test traversal: ${YELLOW}curl 'http://example.com/file=../../etc/passwd${NC}"
    read -rp "Enter result or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Try path traversal payloads${NC}"
        echo -e "${WHITE}Command: curl 'http://example.com/file=../../etc/passwd${NC}"
        read -rp "Enter result: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_46_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 46 Complete! Directory traversal flag:${NC} CS{LEVEL_46_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}Directory traversal not detected${NC}"
        echo -e "${WHITE}Hint: Try payloads like '../etc/passwd'${NC}"
        return 1
    fi
}
