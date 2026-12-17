document.addEventListener('DOMContentLoaded', () => {
    // Terminal effect for "whoami"
    const resultElement = document.getElementById('whoami-result');
    const text = "root@cybersentinel:~$ whoami\n" +
                 "Status: Ethical Hacker\n" +
                 "Academy: CyberSentinel v1.0\n" +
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
            <p><strong>Installation/Running:</strong></p>
            <pre><code>bash core/game_engine.sh ${level}</code></pre>
            <p><strong>Skills:</strong> Security hardening, Linux analysis, and ethical hacking.</p>
        </div>
    `;

    // Scroll to the terminal output
    output.scrollIntoView({ behavior: 'smooth' });
}

function scrollIntoView(selector) {
    document.querySelector(selector).scrollIntoView({ behavior: 'smooth' });
}
