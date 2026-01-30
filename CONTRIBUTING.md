# Contributing to Bambu Lab Cloud Bridge Guide

First off, thank you for considering contributing to this project! 🎉

The Bambu Lab Cloud Bridge guide exists to help beginners set up remote 3D printer control, and every contribution makes it better for the community.

## 🌟 How Can I Contribute?

### 1. Reporting Bugs or Issues

Found a mistake in the guide? Something not working?

**Before submitting:**
- Check if the issue already exists in [GitHub Issues](https://github.com/reachkamrul/bambu-lab-cloud-bridge/issues)
- Make sure you've followed all steps in the guide
- Check the troubleshooting section

**When submitting an issue, include:**
- Clear description of the problem
- What step you were on
- Your printer model
- Your router model (if relevant)
- Error messages or screenshots
- What you've already tried

### 2. Suggesting Enhancements

Have an idea to make the guide better?

**Examples of good enhancement suggestions:**
- Additional router-specific instructions
- More detailed screenshots
- Clearer explanations of technical terms
- New troubleshooting scenarios
- Translation to other languages
- Video tutorial links

**To suggest an enhancement:**
- Open a GitHub Issue with the "enhancement" label
- Describe the enhancement clearly
- Explain why it would be helpful
- Include examples if possible

### 3. Improving Documentation

The guide can always be clearer!

**Documentation improvements include:**
- Fixing typos and grammar
- Adding missing steps
- Improving explanations
- Adding screenshots or diagrams
- Creating quick reference cards
- Adding router-specific guides

**How to contribute documentation:**
1. Fork the repository
2. Make your changes in a new branch
3. Submit a pull request
4. Describe what you improved

### 4. Adding Screenshots

Visual aids help tremendously!

**Needed screenshots:**
- Oracle Cloud console steps
- Router configuration screens (various brands)
- Printer settings screens
- Bambuddy interface
- Common error messages

**Screenshot guidelines:**
- Use PNG format
- Blur out personal information (IPs, names, etc.)
- Highlight important areas with arrows or boxes
- Include descriptive filenames
- Place in appropriate folder (see structure below)

### 5. Creating Video Tutorials

Video tutorials are incredibly helpful for beginners!

**If you create a video tutorial:**
- Link to it in the README
- Cover the complete setup process
- Speak clearly and at a comfortable pace
- Include chapters/timestamps
- Show both successes and how to fix errors

### 6. Testing and Verification

Tried the guide? Let us know!

**Share your experience:**
- What printer model you used
- What worked well
- What was confusing
- How long it took
- Any issues you encountered

## 📁 Repository Structure

```
bambu-lab-cloud-bridge/
├── README.md                          # Main repository page
├── bambu-lab-cloud-bridge-guide.md   # Complete step-by-step guide
├── CONTRIBUTING.md                    # This file
├── LICENSE                            # MIT License
├── docker-compose.yml                 # Bambuddy config
│
├── screenshots/                       # All screenshots
│   ├── oracle-cloud/
│   │   ├── 01-create-account.png
│   │   ├── 02-create-instance.png
│   │   └── ...
│   ├── router-setup/
│   │   ├── tplink/
│   │   ├── asus/
│   │   ├── netgear/
│   │   └── ...
│   ├── printer-settings/
│   │   ├── a1-lan-mode.png
│   │   ├── developer-mode.png
│   │   └── ...
│   └── bambuddy-interface/
│       ├── login-page.png
│       ├── add-printer.png
│       └── ...
│
├── troubleshooting/                   # Additional troubleshooting
│   ├── connection-issues.md
│   ├── camera-problems.md
│   └── router-specific/
│       ├── tplink.md
│       ├── asus.md
│       └── ...
│
└── translations/                      # Translations (future)
    ├── README_es.md
    ├── README_fr.md
    └── ...
```

## 🔄 Pull Request Process

### Before Submitting

1. **Test your changes** - Make sure everything works
2. **Check formatting** - Use proper Markdown syntax
3. **Update table of contents** - If you added new sections
4. **Check links** - Ensure all links work
5. **Spell check** - Fix typos and grammar

### Submitting a Pull Request

1. Fork the repository
2. Create a new branch from `main`:
   ```bash
   git checkout -b feature/your-feature-name
   ```
3. Make your changes
4. Commit with a clear message:
   ```bash
   git commit -m "Add: Router-specific guide for Asus routers"
   ```
5. Push to your fork:
   ```bash
   git push origin feature/your-feature-name
   ```
6. Open a Pull Request on GitHub
7. Describe your changes clearly
8. Link to any related issues

### Pull Request Guidelines

**Good PR titles:**
- ✅ "Add: Screenshots for Oracle Cloud setup"
- ✅ "Fix: Typo in port forwarding section"
- ✅ "Improve: Clarify Docker installation steps"
- ✅ "Docs: Add troubleshooting for camera issues"

**Bad PR titles:**
- ❌ "Update"
- ❌ "Changes"
- ❌ "Fix stuff"

**In your PR description, include:**
- What you changed
- Why you changed it
- Any testing you did
- Screenshots (if relevant)

## 📝 Style Guide

### Markdown Formatting

**Use proper heading hierarchy:**
```markdown
# Main Title (H1) - Only one per file
## Major Section (H2)
### Subsection (H3)
#### Detail (H4)
```

**Code blocks:**
```markdown
Use triple backticks with language:
​```bash
sudo apt update
​```
```

**Lists:**
```markdown
Unordered:
- Item one
- Item two
  - Nested item

Ordered:
1. First step
2. Second step
   - Sub-step
```

**Emphasis:**
```markdown
*Italic* or _Italic_
**Bold** or __Bold__
***Bold Italic***
```

**Links:**
```markdown
[Link Text](https://url.com)
```

**Images:**
```markdown
![Alt Text](path/to/image.png)
```

### Writing Style

**For beginners:**
- Use simple language
- Explain technical terms
- Provide examples
- Add "What this does" explanations
- Include expected outcomes

**Tone:**
- Friendly and encouraging
- Patient and understanding
- Clear and direct
- Positive and supportive

**Avoid:**
- Jargon without explanation
- Assumptions about knowledge
- Condescending language
- Unclear instructions

**Good example:**
```markdown
### Step 1: Access Your Router

1. **Open your web browser** (Chrome, Firefox, or Edge)
2. **Type your router's address** in the address bar:
   - For TP-Link routers: `http://192.168.0.1`
   - For other routers: Check the sticker on the bottom
3. **Press Enter**
4. **Enter your username and password** (often `admin/admin`)

**What this does:** Logs you into your router's admin panel where you can
configure network settings.
```

## 🌍 Translation Guidelines

Planning to translate the guide?

**Before starting:**
- Check if translation already exists
- Open an issue to coordinate
- Follow the same structure as English version

**Translation tips:**
- Maintain the same formatting
- Keep code blocks in English (commands don't change)
- Translate comments in code
- Keep technical terms consistent
- Adapt examples to local context if needed

**File naming:**
```
README_es.md (Spanish)
README_fr.md (French)
README_de.md (German)
README_ja.md (Japanese)
bambu-lab-cloud-bridge-guide_es.md
```

## 🐛 Reporting Security Issues

**Found a security vulnerability?**

**DO NOT** open a public issue!

Instead:
- Email: reachkamrul@gmail.com
- Use GitHub Security Advisories (if enabled)
- We'll address it ASAP and credit you

**Examples of security issues:**
- Exposed credentials in examples
- Insecure default configurations
- Privacy concerns

## ✅ Checklist for Contributors

Before submitting your contribution:

- [ ] I've read this contributing guide
- [ ] I've tested my changes (if applicable)
- [ ] I've checked for typos and grammar errors
- [ ] I've followed the style guide
- [ ] I've added screenshots (if applicable)
- [ ] I've updated the table of contents (if needed)
- [ ] I've linked to related issues (if any)
- [ ] My commit messages are clear
- [ ] I've signed off my commits (optional)

## 💬 Getting Help

**Need help with your contribution?**

- Comment on the related issue
- Join discussions in Pull Requests
- Ask in GitHub Discussions (if enabled)
- Reach out to maintainers

## 🏆 Recognition

All contributors will be:
- Listed in the README acknowledgments
- Credited in release notes (for significant contributions)
- Appreciated by the community! 🙌

## 📜 Code of Conduct

### Our Pledge

We are committed to making participation in this project a harassment-free experience for everyone, regardless of:
- Age
- Body size
- Disability
- Ethnicity
- Gender identity and expression
- Level of experience
- Nationality
- Personal appearance
- Race
- Religion
- Sexual identity and orientation

### Our Standards

**Positive behavior:**
- ✅ Using welcoming and inclusive language
- ✅ Being respectful of differing viewpoints
- ✅ Gracefully accepting constructive criticism
- ✅ Focusing on what's best for the community
- ✅ Showing empathy towards others

**Unacceptable behavior:**
- ❌ Trolling, insulting, or derogatory comments
- ❌ Personal or political attacks
- ❌ Public or private harassment
- ❌ Publishing others' private information
- ❌ Spam or self-promotion

### Enforcement

Violations may result in:
1. Warning
2. Temporary ban
3. Permanent ban

Report issues to: reachkamrul@gmail.com

## 📞 Contact

**Questions about contributing?**

- GitHub Issues: [Ask a question](https://github.com/reachkamrul/bambu-lab-cloud-bridge/issues)
- Email: reachkamrul@gmail.com

---

## 🎉 Thank You!

Your contributions help thousands of people successfully set up their Bambu Lab printers for remote control.

Every improvement, no matter how small, makes a difference! 🙏

**Happy Contributing!** 🚀

---

*Last updated: January 30, 2026*
