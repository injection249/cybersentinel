import os

levels_data = [
    # 1-10: File System & Basics
    ("1", "Hidden Files", "Find the hidden flag file in the directory.", "ls -a", "CS{HIDDEN_FILES_MASTERED}"),
    ("2", "File Permissions", "Find a file with execute permissions.", "chmod +x", "CS{PERM_EXEC_GRANTED}"),
    ("3", "Reading System Info", "Find the OS release details.", "cat /etc/os-release", "CS{LINUX_OS_FOUND}"),
    ("4", "Navigating Paths", "Locate a file in a deeply nested directory.", "find . -name flag.txt", "CS{DEEP_PATH_NAVIGATED}"),
    ("5", "Inspecting Logs", "Find an authorization failure in a log file.", "grep 'Failed' auth.log", "CS{LOG_FAIL_FOUND}"),
    ("6", "File Hashes", "Calculate the MD5 hash of secret.txt.", "md5sum secret.txt", "CS{MD5_HASH_VERIFIED}"),
    ("7", "Environment Variables", "Find the hidden FLAG variable in the environment.", "env | grep FLAG", "CS{ENV_VAR_EXPOSED}"),
    ("8", "Symbolic Links", "Find the target of the broken symlink.", "readlink link", "CS{SYMLINK_DISCOVERED}"),
    ("9", "Disk Space Analysis", "Find the largest file in the directory.", "du -sh * | sort -h", "CS{BIG_FILE_LOCATED}"),
    ("10", "Archives & Compression", "Extract a tar.gz archive to find the flag.", "tar -xzf archive.tar.gz", "CS{ARCHIVE_EXTRACTED}"),

    # 11-20: Text Processing & Regex
    ("11", "Regex Basics", "Find all email addresses in the data file.", "grep -E '[a-z]+@[a-z]+.com'", "CS{REGEX_EMAILS_EXTRACTED}"),
    ("12", "AWK Column Filtering", "Extract the 3rd column of the CSV file.", "awk -F',' '{print $3}'", "CS{AWK_COLUMN_PARSED}"),
    ("13", "SED Text Replacement", "Replace 'admin' with 'root' in the config.", "sed 's/admin/root/g'", "CS{SED_REPLACEMENT_DONE}"),
    ("14", "Sorting & Uniq", "Count the unique IP addresses in the access log.", "sort | uniq -c", "CS{UNIQUE_IPS_COUNTED}"),
    ("15", "Base64 Decoding", "Decode the base64 encoded flag string.", "base64 -d", "CS{BASE64_DECODED_SUCCESS}"),
    ("16", "ROT13 Cipher", "Decrypt the ROT13 ciphered flag.", "tr 'A-Za-z' 'N-ZA-Mn-za-m'", "CS{ROT13_CIPHER_SOLVED}"),
    ("17", "HEX Encoding", "Convert hex string back to plain text.", "xxd -r -p", "CS{HEX_CONVERTED_OK}"),
    ("18", "String Extraction", "Find readable strings in a binary file.", "strings binary.bin", "CS{STRINGS_EXTRACTED}"),
    ("19", "Diff Files", "Find the difference between two config files.", "diff file1 file2", "CS{DIFF_CHANGES_FOUND}"),
    ("20", "JSON Parsing", "Extract the secret key from the JSON payload.", "jq .secret", "CS{JSON_PARSED_KEY}"),

    # 21-30: Network & Reconnaissance
    ("21", "Ping Sweep", "Identify active hosts on the subnet.", "ping -c 1", "CS{HOSTS_SWEPT_ACTIVE}"),
    ("22", "Port Scanning Logic", "Find which port is open on the target.", "nc -zv target 80", "CS{OPEN_PORT_FOUND}"),
    ("23", "DNS Lookup", "Find the TXT record of the domain.", "dig TXT domain.com", "CS{DNS_TXT_RECORD_OK}"),
    ("24", "HTTP Headers", "Inspect HTTP response headers for a secret banner.", "curl -I target.com", "CS{HTTP_HEADER_EXPOSED}"),
    ("25", "SSH Authentication", "Connect to the SSH server using the key.", "ssh -i key.pem user@host", "CS{SSH_ACCESS_GRANTED}"),
    ("26", "Netstat Connections", "Find active listening connections.", "netstat -tuln", "CS{LISTENING_PORTS_FOUND}"),
    ("27", "FTP File Transfer", "Download a secret file from an anonymous FTP server.", "wget ftp://target/flag", "CS{FTP_ANON_DOWNLOADED}"),
    ("28", "Packet Sniffing Basics", "Find the password inside the pcap file.", "tcpdump -r capture.pcap", "CS{PCAP_PASS_EXTRACTED}"),
    ("29", "WHOIS Lookup", "Find the registrant email of the target domain.", "whois domain.com", "CS{WHOIS_INFO_GATHERED}"),
    ("30", "MAC Address Analysis", "Identify the vendor of the target MAC address.", "arp -a", "CS{MAC_VENDOR_IDENTIFIED}"),

    # 31-40: System Privilege & Exploitation Concepts
    ("31", "SUID Executables", "Find files with SUID permission enabled.", "find / -perm -4000", "CS{SUID_BINARY_FOUND}"),
    ("32", "Cronjob Analysis", "Inspect cronjobs for insecure scheduled tasks.", "cat /etc/crontab", "CS{CRON_VULN_DISCOVERED}"),
    ("33", "Sudo Permissions", "Check current user's sudo privileges.", "sudo -l", "CS{SUDO_PRIVS_EXPOSED}"),
    ("34", "Process Monitoring", "Find the process running as root unexpectedly.", "ps aux | grep root", "CS{ROOT_PROC_SPOTTED}"),
    ("35", "Path Hijacking", "Exploit a writable directory in PATH.", "export PATH=/tmp:$PATH", "CS{PATH_HIJACKED_SUCCESS}"),
    ("36", "Log Tampering Detection", "Find erased lines in log files.", "lastlog", "CS{LOG_TAMPER_DETECTED}"),
    ("37", "Wildcard Exploitation", "Exploit wildcard expansion in a tar command.", "touch -- --checkpoint=1", "CS{WILDCARD_EXPLOITED}"),
    ("38", "Shared Object Injection", "Find missing shared library paths.", "ldd binary", "CS{SHARED_OBJ_INJECTED}"),
    ("39", "NFS Export Vulnerabilities", "Find no_root_squash NFS exports.", "cat /etc/exports", "CS{NFS_NO_ROOT_SQUASH}"),
    ("40", "Kernel Version Check", "Identify the Linux kernel version for vulnerabilities.", "uname -r", "CS{KERNEL_VERSION_CHECKED}"),

    # 41-50: Web Hacking & Cryptography
    ("41", "SQL Injection Basics", "Find the bypass payload for basic login.", "' OR '1'='1", "CS{SQLI_BYPASS_SUCCESS}"),
    ("42", "XSS Payload Finding", "Identify the unescaped parameter.", "<script>alert(1)</script>", "CS{XSS_PARAMETER_FOUND}"),
    ("43", "Directory Traversal", "Exploit path traversal to read /etc/passwd.", "../../etc/passwd", "CS{PATH_TRAVERSAL_OK}"),
    ("44", "Command Injection", "Exploit un-sanitized command execution.", "; cat /etc/passwd", "CS{CMD_INJECTION_SUCCESS}"),
    ("45", "CSRF Token Bypass", "Identify missing CSRF protections.", "missing_token", "CS{CSRF_BYPASS_FOUND}"),
    ("46", "JWT Token Decoding", "Decode and modify the payload of a JWT.", "jwt.io payload", "CS{JWT_MODIFIED_ADMIN}"),
    ("47", "Cookie Manipulation", "Modify the 'admin=false' cookie.", "admin=true", "CS{COOKIE_ELEVATED}"),
    ("48", "File Upload Vulnerability", "Bypass file extension restrictions.", "shell.php.jpg", "CS{FILE_UPLOAD_BYPASSED}"),
    ("49", "Steganography", "Extract hidden data inside an image.", "steghide extract", "CS{STEGO_DATA_REVEALED}"),
    ("50", "Final Root Challenge", "Combine all skills to gain ultimate root flag.", "root_access", "CS{ULTIMATE_SENTINEL_ROOT_2026}")
]

os.makedirs("levels", exist_ok=True)

for lvl_id, title, desc, hint, flag in levels_data:
    file_path = f"levels/level_{lvl_id}.sh"
    content = f"""#!/usr/bin/env bash

level_{lvl_id}_main() {{
    local tmp_dir="/tmp/cybersentinel_lvl{lvl_id}_$$"
    mkdir -p "$tmp_dir"
    cd "$tmp_dir"

    echo -e "${{YELLOW}}Level {lvl_id}: {title}${{NC}}"
    echo "{desc}"
    echo -e "${{BLUE}}Hint/Tool: {hint}${{NC}}"
    echo ""

    local attempt=0
    while [[ $attempt -lt 3 ]]; do
        read -rp "Enter Flag: " user_flag
        if [[ "$user_flag" == "{flag}" ]]; then
            echo -e "${{GREEN}}Correct! Excellent work, Agent.${{NC}}"
            cd - > /dev/null
            rm -rf "$tmp_dir"
            return 0
        else
            echo -e "${{RED}}Incorrect Flag! Attempt $((attempt+1))/3${{NC}}"
            ((attempt++))
        fi
    done

    cd - > /dev/null
    rm -rf "$tmp_dir"
    return 1
}}
"""
    with open(file_path, "w", encoding="utf-8") as f:
        f.write(content)

print("Generated 50 levels successfully!")
