#!/usr/bin/env bash
# Level 12: Network - Packet Analysis
# Mission: Analyze packet capture to find the flag

level_12_main() {
    echo -e "${CYAN}========================================${NC}"
    echo -e "${CYAN}Level 12: Network - Packet Analysis${NC}"
    echo -e "${CYAN}========================================${NC}"
    echo -e "${WHITE}Mission:${NC} Analyze the packet capture file for the flag"
    echo -e "${WHITER}Hint:${NC} Use 'tcpdump' or 'strings' on pcap file"
    echo -e "${WHITE}Command:${NC} strings capture.pcap | grep -i 'CS{'"
    echo -e "${WHITE}Look for readable text in network packets${NC}"
    echo ""
    read -rp "Enter found flag or type 'hint' for help: " user_input

    if [[ "$user_input" == "hint" ]]; then
        echo -e "${YELLOW}Hint: Extract strings from pcap file${NC}"
        echo -e "${WHITE}Use: strings capture.pcap | grep 'CS{'${NC}"
        read -rp "Enter found flag or type 'flag' to submit: " user_input
    fi

    if [[ "$user_input" == "CS{LEVEL_12_COMPLETED}" ]]; then
        echo -e "${GREEN}🎉 Level 12 Complete! Packet analysis flag:${NC} CS{LEVEL_12_COMPLETED}"
        return 0
    else
        echo -e "${YELLOW}No flag found in packets${NC}"
        echo -e "${WHITE}Hint: Use 'strings' on the pcap file${NC}"
        return 1
    fi
}
