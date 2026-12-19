# 🛡️ CyberSentinel: Ethical Hacking Academy (50 Levels)

> An open-source, terminal-based educational game designed to teach ethical hacking, Linux administration, and penetration testing fundamentals through 50 progressive levels.

![CyberSentinel Banner](https://injection249.github.io/cybersentinel/banner.png)

---

## 🌟 Quick Overview

**CyberSentinel** is a educational terminal game that guides players through 50 structured levels of ethical hacking concepts. From basic filesystem navigation to advanced cryptography, each level teaches practical Linux skills in a Kali Linux-styled interface.

- **🎯 50 Progressive Levels** - Covering filesystem, networking, privilege escalation, web hacking, and cryptography
- **🐉 Kali Linux Aesthetic** - Dark mode with neon green `#00ff66` accents, CRT scanlines, and Kali Dragon branding
- **💻 Web-Deployable** - Play directly at `https://injection249.github.io/cybersentinel/`
- **🔒 Security-First** - No hardcoded secrets, validated input, XDG-compliant data paths

---

## 🚀 Quick Start

### 1. Clone the Repository
```bash
git clone https://github.com/injection249/cybersentinel.git
cd cybersentinel
```

### 2. Run the Game Engine (Terminal)
```bash
bash core/game_engine.sh
```

### 3. Play via Web Browser
Open directly: `https://injection249.github.io/cybersentinel/`

### 4. Docker (Optional)
```bash
docker build -t cybersentinel .
docker run -p 3000:3000 cybersentinel
```

---

## 📂 Project Structure

```
cybersentinel/
├── core/
│   └── game_engine.sh     # Main game engine and score tracker
├── levels/
│   ├── level_1.sh         # Level 1 challenge
│   ├── ...                # Levels 2 through 49
│   └── level_50.sh        # Level 50 final root challenge
├── index.html             # Interactive web dashboard
├── style.css              # Kali Linux terminal theme & glassmorphism
├── script.js              # Terminal typing effects & level inspector
├── .nojekyll              # Bypasses Jekyll for GitHub Pages
├── package.json           # npm package configuration
├── Dockerfile             # Container support
└── docker-compose.yml     # Local development
```

---

## 🛠️ Levels Overview

### 📚 Level Categories

1. **📁 File System & Basics** (Levels 1-10)
   - File system navigation and hidden files
   - Pattern matching with grep
   - File permissions and ownership
   - Environment variables
   - Symbolic links and shortcuts

2. **📝 Text Processing & Regex** (Levels 11-20)
   - awk for text processing and field extraction
   - Number system conversions (hex/decimal)
   - Basic encryption/decryption techniques

3. 🌐 **🌐 Network & Reconnaissance** (Levels 21-30)
   - Network tools and ping
   - Basic reconnaissance techniques
   - Port scanning fundamentals

4. 🛡️ **🛡️ Privilege Escalation Concepts** (Levels 31-40)
   - Sudo and permission escalation
   - File ownership exploitation
   - Kernel exploit basics

5. 🔐 **🔐 Web Hacking & Cryptography** (Levels 41-50)
   - Web application vulnerabilities
   - Encoding/decoding techniques
   - Cryptographic challenges

---

## 🎮 How to Play

Each level presents a challenge where you must enter the correct flag format:

```
CS{LEVEL_<N>_COMPLETED}
```

- If your answer is incorrect, the game keeps you in the level with hints
- Correct answers advance you to the next level
- Your progress is saved and you can resume anytime

---

## 🔒 Security

This project follows strict security guidelines:

- ✅ **No eval** - No command injection risks
- ✅ **Input validation** - All user input validated against regex patterns
- ✅ **XDG-compliant paths** - Score data stored in `~/.local/share/cybersentinel/`
- ✅ **No hardcoded secrets** - Zero API keys or credentials in the codebase
- ✅ **Secure by design** - Built following ethical hacking education principles

---

## 🏷️ Topics

Covering fundamental cybersecurity concepts:

- **Ethical Hacking** - Legal and educational penetration testing
- **Bash Scripting** - Linux command line automation
- **Cybersecurity Education** - Beginner-to-intermediate concepts
- **Kali Linux** - Security-focused Linux distribution
- **CTF (Capture The Flag)** - Flag-format-based learning challenges
- **Linux Administration** - System navigation and permissions
- **Cryptography** - Basic encoding and decoding techniques
- **Web Security** - Web application vulnerability concepts

---

## 📜 License

Distributed under the **MIT License**. See `LICENSE` for more information.

---

## 🤝 Contributing

Contributions are welcome! Please read the following guidelines:

1. **Fork** the repository on GitHub
2. **Create a feature branch** (`git checkout -b feature/AmazingFeature`)
3. **Add levels** following the existing pattern in `levels/level_N.sh`
4. **Update** README with new level descriptions
5. **Submit a Pull Request**

### Development Setup

```bash
# Clone and explore
git clone https://github.com/injection249/cybersentinel.git
cd cybersentinel

# Run the game
bash core/game_engine.sh

# Test a specific level
bash core/game_engine.sh 1

# Web interface
npx serve .
```

---

## 🙏 Acknowledgments

- Inspired by classic CTF challenges and educational security games
- Kali Linux aesthetic design
- Open source community for education

---

## 📬 Contact

- **GitHub**: [@injection249](https://github.com/injection249)
- **Repository**: [injection249/cybersentinel](https://github.com/injection249/cybersentinel)
- **Issue Tracker**: [GitHub Issues](https://github.com/injection249/cybersentinel/issues)