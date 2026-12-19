#!/usr/bin/env bash
# Level 26: Network - DNS Enumeration
# Mission: Enumerate DNS records for a domain

level_26_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 26: Network - DNS Enumeration${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Enumerate DNS records using dig or nslookup"
    echo -e "${WHITER}Hint:${NC} Use 'dig' to query DNS records for a domain"
    echo -e "${WHITE}Command:${NC} dig example.com ANY"
    echo -e "${WHITE}Look for all DNS record types${NC}"
    echo ""
    echo -e "${WHITE}Enumerate DNS: dig example.com ANY${NC}"
    read -rp "Enter DNS record or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Use 'dig' to query DNS records${NC}"
        echo -e "${WHITE}Command: dig example.com ANY${NC}"
        read -rp "Enter record or type 'dig' to query: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_26_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 26 Complete! DNS enumeration flag:${NC} CS{LEVEL_26_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}DNS records not found${NC}"
        echo -e "${WHITE}Hint: Use 'dig' to query DNS records${NC}"
        return 1
    fi
}
