document.addEventListener('DOMContentLoaded', () => {
    // Terminal effect for "whoami"
    const resultElement = document.getElementById('whoami-result');
    const text = "root@cybersentinel:~$ whoami\n" +
                 "Status: Ethical Hacker\n" +
                 "CTF Games: CyberSentinel v1.0\n" +
                 "Ready for Level 01 initiation.";

    let i = 0;
    function typeEffect() {
        if (i < text.length) {
            resultElement.innerText += text.charAt(i);
            i++;
            setTimeout(typeEffect, 30);
        }
    }
    resultElement.innerText = "";
    typeEffect();

    // Populate Levels
    const levelsContainer = document.getElementById('levels-container');
    for (let i = 1; i <= 50; i++) {
        const badge = document.createElement('div');
        badge.className = 'level-badge';
        badge.textContent = `Level ${i}`;
        badge.onclick = () => showLevelDetails(i);
        levelsContainer.appendChild(badge);
    }
});

function showLevelDetails(level) {
    const output = document.getElementById('terminal-output');
    output.innerHTML = `
        <div class="prompt">root@cybersentinel:~$ cat levels/level_${level}.sh</div>
        <div id="level-desc" style="color: var(--kali-green);">
            <h3>Level ${level}: Ethical Hacking Challenge</h3>
            <p><strong>Mission:</strong> Solve the technical challenge to capture the flag.</p>
            <p><strong>Flag Format:</strong> CS{LEVEL_${level}_COMPLETED}</p>
            <p><strong>Description:</strong> ${getLevelDescription(level)}</p>
            <p><strong>Installation/Running:</strong></p>
            <pre><code>bash core/game_engine.sh ${level}</code></pre>
            <p><strong>Skills:</strong> Security hardening, Linux analysis, and ethical hacking.</p>
        </div>
    `;

    // Scroll to the terminal output
    output.scrollIntoView({ behavior: 'smooth' });
}

function getLevelDescription(level) {
    const descriptions = {
        1: "Introduction to file system navigation and hidden files. Find the secret flag in the current directory.",
        2: "Learn to use grep for pattern matching. Search for the flag in log files using regex.",
        3: "Understand file permissions and ownership. Change permissions to reveal the hidden flag.",
        4: "Explore environment variables and their values. Find the flag in env vars.",
        5: "Work with symbolic links and shortcuts. Follow the link to find the flag.",
        6: "Master archiving with tar and zip. Extract the archive to find the flag.",
        7: "Use awk for text processing and field extraction. Parse the data to find the flag.",
        8: "Convert between number systems. Decode the hex/decimal flag.",
        9: "Apply basic encryption/decryption. Break the code to find the flag.",
        10: "Introduction to network tools. Use ping and basic reconnaissance."
    };
    return descriptions[level] || "Complete the ethical hacking challenge to capture the flag.";
}

function scrollIntoView(selector) {
    document.querySelector(selector).scrollIntoView({ behavior: 'smooth' });
}
