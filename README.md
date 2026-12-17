# 🛡️ CyberSentinel: Ethical Hacking Academy (50 Levels)

> An open-source, terminal-based educational game designed to teach ethical hacking, Linux administration, and penetration testing fundamentals through 50 progressive levels.

---

## 🐉 Features
- **50 Structured Levels**: Ranging from basic file inspection to advanced privilege escalation and web security.
- **Kali Linux Terminal Aesthetic**: Designed with a sleek, translucent dark-mode terminal theme, neon green highlights, and the iconic Kali Dragon logo.
- **Interactive Web Interface**: Complete with simulated terminal commands (`whoami`), level detail views, and browser playability.
- **Security First**: Built following strict security guidelines (no command injection vulnerabilities, XDG-compliant scoring, zero API keys exposed).

---

## 🚀 Installation & Quick Start

### 1. Clone the Repository
```bash
git clone https://github.com/injection249/cybersentinel.git
cd cybersentinel
```

### 2. Run the Game Engine
To start your training in the terminal:
```bash
bash core/game_engine.sh
```

### 3. Play Specific Levels
You can jump directly to any unlocked level (1-50):
```bash
bash core/game_engine.sh 1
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
├── web/
│   ├── index.html         # Interactive web dashboard
│   ├── style.css          # Kali Linux terminal theme & glassmorphism
│   └── script.js          # Terminal typing effects & level inspector
├── .nojekyll              # Bypasses Jekyll for GitHub Pages
└── README.md              # Project documentation
```

---

## 🛠️ Topics Covered
1. **File System & Basics** (Levels 1-10)
2. **Text Processing & Regex** (Levels 11-20)
3. **Network & Reconnaissance** (Levels 21-30)
4. **Privilege Escalation Concepts** (Levels 31-40)
5. **Web Hacking & Cryptography** (Levels 41-50)

---

## 📄 License
Distributed under the **MIT License**.
