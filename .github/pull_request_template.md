name: Pull Request Template
about: Template for contributing to CyberSentinel
---

## 📝 Pull Request Template

### Summary
Please describe the changes you're making and the motivation for this PR.

### What does this PR do?
<!-- Describe the changes you're making -->

### Level Changes (if applicable)
- Which level files were added/modified?
- Do the level files follow the established pattern?
- Is the flag format `CS{LEVEL_<N>_COMPLETED}` used consistently?

### Security Review
- Are there any hardcoded secrets or API keys in the changed files?
- Does the change follow the security guidelines (no `eval`, input validation, XDG paths)?
- Are there any command injection risks introduced?

### Test Plan
- How have you tested the changes?
- Can the maintainers verify the levels work correctly?

### Checklist
- [ ] I have read the contributing guidelines
- [ ] My code follows the project's style guidelines
- [ ] I have added/updated documentation as needed
- [ ] I have tested my changes locally
- [ ] No hardcoded secrets or API keys

---