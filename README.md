# 🚀 Bambu Lab Cloud Bridge - Complete Setup Guide

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![GitHub Stars](https://img.shields.io/github/stars/reachkamrul/bambu-lab-cloud-bridge?style=social)](https://github.com/reachkamrul/bambu-lab-cloud-bridge)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](http://makeapullrequest.com)

> **Control your Bambu Lab 3D Printer from anywhere in the world using Oracle Cloud Free Tier and Bambuddy!**

<p align="center">
  <img src="https://img.shields.io/badge/Printer-Bambu%20Lab-orange" alt="Bambu Lab"/>
  <img src="https://img.shields.io/badge/Cloud-Oracle%20Free%20Tier-red" alt="Oracle Cloud"/>
  <img src="https://img.shields.io/badge/Software-Bambuddy-blue" alt="Bambuddy"/>
  <img src="https://img.shields.io/badge/Cost-$0%20Forever-green" alt="Free Forever"/>
</p>

---

## 🎯 What Does This Do?

This guide helps you set up **remote control** for your Bambu Lab 3D printer so you can:

- ✅ **Monitor prints from anywhere** - Check your printer from work, vacation, or anywhere with internet
- ✅ **Start, stop, and pause prints remotely** - Full control from your phone or computer
- ✅ **View live camera feed** - Watch your prints in real-time
- ✅ **Manage files remotely** - Upload STL/3MF files and download timelapses
- ✅ **Bypass regional restrictions** - No dependence on Bambu Lab's cloud servers
- ✅ **Avoid ISP limitations** - Works even with CG-NAT (Carrier-Grade NAT)
- ✅ **100% Free** - Using Oracle Cloud's permanent free tier!

## 🖨️ Compatible Printers

This guide works with **all Bambu Lab printers:**

- ✅ Bambu Lab A1
- ✅ Bambu Lab A1 Mini
- ✅ Bambu Lab P1P
- ✅ Bambu Lab P1S
- ✅ Bambu Lab X1C
- ✅ Bambu Lab X1E

## 👥 Who Is This For?

This guide is designed for **complete beginners** who:

- ❌ Have **never used** Linux, Docker, or cloud servers before
- ❌ Don't know what MQTT, SSH, or port forwarding means
- ✅ Own a Bambu Lab printer
- ✅ Want remote control capabilities
- ✅ Are willing to follow detailed step-by-step instructions

**Don't worry if you're not technical!** Every step is explained in simple language with screenshots and troubleshooting tips.

## ⏱️ Time Required

- **First-time setup:** 1-2 hours
- **Maintenance:** 5 minutes per month (optional updates)

## 💰 Cost

**Completely FREE!** (with one small exception)

- ✅ **Oracle Cloud Server:** FREE forever (no credit card charges)
- ✅ **Bambuddy Software:** FREE (open source)
- ✅ **This Guide:** FREE
- ❓ **Real Public IP from ISP:** Usually free, some ISPs charge $5-10/month

**Total: $0-10 per month**

## 📚 Complete Guide

**👉 [Read the Complete Step-by-Step Guide](./bambu-lab-cloud-bridge-guide.md)**

The complete guide includes:

1. **Understanding the Basics** - What is cloud computing, Docker, and MQTT?
2. **Oracle Cloud Setup** - Create free account and server
3. **Home Network Configuration** - Router setup and port forwarding
4. **Printer Configuration** - Enable LAN mode and developer mode
5. **Bambuddy Installation** - Deploy the application
6. **Testing & Verification** - Make sure everything works
7. **Troubleshooting** - Solutions to common problems
8. **FAQ** - Answers to frequently asked questions
9. **Security Best Practices** - Keep your setup secure
10. **Advanced Features** - Timelapses, multiple printers, and more

## 🚀 Quick Start (For Experienced Users)

If you're already familiar with Linux and Docker:

### Prerequisites
- Oracle Cloud Free Tier account
- Real public IP (not CG-NAT)
- Bambu Lab printer with Developer Mode enabled

### Server Setup
```bash
# Update system
sudo apt update && sudo apt upgrade -y

# Install Docker
curl -fsSL https://get.docker.com -o get-docker.sh && sudo sh get-docker.sh
sudo usermod -aG docker $USER
newgrp docker

# Configure firewall
sudo iptables -I INPUT 1 -p tcp --dport 8883 -j ACCEPT
sudo iptables -I INPUT 1 -p tcp --dport 2021 -j ACCEPT
sudo iptables -I INPUT 1 -p udp --dport 2021 -j ACCEPT
sudo iptables -I INPUT 1 -p tcp --dport 990 -j ACCEPT
sudo iptables -I INPUT 1 -p tcp --dport 8000 -j ACCEPT
sudo apt install iptables-persistent -y
sudo netfilter-persistent save

# Deploy Bambuddy
mkdir -p ~/bambuddy && cd ~/bambuddy
cat > docker-compose.yml <<EOF
services:
  bambuddy:
    image: ghcr.io/maziggy/bambuddy:latest
    container_name: bambuddy
    restart: always
    ports:
      - "8000:8000"
    volumes:
      - ./data:/app/data
      - ./backups:/app/backups
    environment:
      - TZ=Asia/Dhaka
    healthcheck:
      test: ["CMD", "curl", "-f", "http://localhost:8000"]
      interval: 30s
      timeout: 10s
      retries: 3
EOF

docker compose up -d
```

### Router Configuration
Forward these ports to your printer's local IP:
- **8883** (TCP) - MQTT
- **2021** (TCP/UDP) - Camera
- **990** (TCP) - FTP

### Oracle Cloud Firewall
Add ingress rules in Security List for:
- Ports: `8000, 8883, 2021 (TCP/UDP), 990`
- Source: `0.0.0.0/0` (or your home IP for better security)

### Access Bambuddy
- Navigate to `http://YOUR_SERVER_IP:8000`
- Create admin account
- Add printer with your home public IP and access code

**For detailed instructions, see the [Complete Guide](./bambu-lab-cloud-bridge-guide.md)**

## 🏗️ Architecture

```
┌─────────────────┐
│   You (Client)  │
│ Phone/Computer  │
└────────┬────────┘
         │ Internet
         ▼
┌─────────────────────────┐
│  Oracle Cloud Server    │
│  (Bambuddy Dashboard)   │
│  Public IP: x.x.x.x     │
└────────┬────────────────┘
         │ Connects to
         ▼
┌─────────────────────────┐
│   Your Home Router      │
│   Public IP: y.y.y.y    │
│   (Port Forwarding)     │
└────────┬────────────────┘
         │ Forwards to
         ▼
┌─────────────────────────┐
│   Bambu Lab Printer     │
│   Local IP: 192.168.0.97│
│   (LAN Only Mode)       │
└─────────────────────────┘
```

## 📖 Repository Contents

```
bambu-lab-cloud-bridge/
├── README.md                           # This file
├── bambu-lab-cloud-bridge-guide.md    # Complete step-by-step guide
├── docker-compose.yml                  # Bambuddy deployment config
├── screenshots/                        # Screenshots for guide
│   ├── oracle-cloud/
│   ├── router-setup/
│   ├── printer-settings/
│   └── bambuddy-interface/
└── troubleshooting/                    # Additional troubleshooting docs
    ├── connection-issues.md
    ├── camera-problems.md
    └── router-specific-guides.md
```

## 🎥 Video Tutorial

*Coming soon! Subscribe to be notified when the video guide is released.*

## 🔧 System Requirements

### Hardware
- **Bambu Lab printer** (any model)
- **Home router** (any brand with port forwarding capability)
- **Computer** for initial setup (Windows, Mac, or Linux)
- **Stable internet** at home

### Cloud Resources (Oracle Free Tier)
- **4 vCPU** (ARM Ampere A1)
- **24 GB RAM**
- **50-200 GB Storage**
- **10 Mbps bandwidth** (unlimited)

### Knowledge Requirements
- ✅ Basic computer skills
- ✅ Ability to read and follow instructions
- ❌ No programming experience needed
- ❌ No Linux experience needed
- ❌ No networking experience needed

## 📱 Features

### Current Features
- ✅ Full printer control (start, stop, pause)
- ✅ Live camera monitoring
- ✅ Temperature monitoring
- ✅ Print job management
- ✅ File upload/download
- ✅ Multi-printer support
- ✅ Timelapse video storage
- ✅ Web-based interface (works on any device)

### Planned Features
- 🔄 Email notifications
- 🔄 Telegram bot integration
- 🔄 Home Assistant integration
- 🔄 Grafana monitoring dashboard
- 🔄 Automatic filament tracking
- 🔄 Print queue management

## 🆘 Getting Help

### Documentation
1. **[Complete Guide](./bambu-lab-cloud-bridge-guide.md)** - Start here!
2. **[FAQ Section](./bambu-lab-cloud-bridge-guide.md#-faq)** - Common questions
3. **[Troubleshooting](./bambu-lab-cloud-bridge-guide.md#-troubleshooting)** - Fix common issues

### Community Support
- **GitHub Issues** - [Report bugs or ask questions](https://github.com/reachkamrul/bambu-lab-cloud-bridge/issues)
- **Reddit** - r/BambuLab community
- **Discord** - Bambu Lab Discord server
- **Bambuddy** - [Official Bambuddy GitHub](https://github.com/Maziggy/Bambuddy)

## 🤝 Contributing

We welcome contributions! Here's how you can help:

### Ways to Contribute
- 📝 **Improve documentation** - Fix typos, add clarity, include more details
- 📸 **Add screenshots** - Visual guides help everyone
- 🐛 **Report bugs** - Found an issue? Let us know!
- 💡 **Suggest features** - Have ideas? Share them!
- 🌍 **Translate** - Help make this guide available in other languages
- 🎥 **Create video tutorials** - Visual learners will thank you!

### How to Contribute
1. Fork this repository
2. Create a new branch (`git checkout -b feature/improvement`)
3. Make your changes
4. Commit your changes (`git commit -am 'Add new feature'`)
5. Push to the branch (`git push origin feature/improvement`)
6. Create a Pull Request

**All contributions are appreciated!** 🙏

## ⭐ Star History

If this guide helped you, please consider:
- ⭐ **Starring this repository** - Shows appreciation and helps others find it
- 🔀 **Forking and sharing** - Spread the knowledge!
- 💬 **Leaving feedback** - Tell us what worked or what needs improvement

## 📜 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

**You are free to:**
- ✅ Use this guide for personal or commercial purposes
- ✅ Modify and redistribute
- ✅ Share with anyone

**Attribution appreciated but not required!**

## 🙏 Acknowledgments

- **[Maziggy](https://github.com/Maziggy)** - Creator of Bambuddy
- **Oracle Cloud** - For providing permanent free tier
- **Bambu Lab** - For making excellent 3D printers
- **Community Contributors** - Everyone who helped improve this guide
- **You!** - For taking the time to set this up

## 📊 Project Stats

![GitHub repo size](https://img.shields.io/github/repo-size/reachkamrul/bambu-lab-cloud-bridge)
![GitHub issues](https://img.shields.io/github/issues/reachkamrul/bambu-lab-cloud-bridge)
![GitHub pull requests](https://img.shields.io/github/issues-pr/reachkamrul/bambu-lab-cloud-bridge)
![GitHub last commit](https://img.shields.io/github/last-commit/reachkamrul/bambu-lab-cloud-bridge)

## ⚠️ Disclaimer

**Important notices:**

- ⚠️ This guide is provided as-is without warranty
- ⚠️ Follow instructions at your own risk
- ⚠️ Not affiliated with Bambu Lab or Oracle
- ⚠️ May void printer warranty (check with Bambu Lab)
- ⚠️ Opening ports to the internet has security implications
- ⚠️ Always use strong passwords and keep software updated

**By following this guide, you acknowledge these risks and accept responsibility for your setup.**

## 📞 Contact

- **GitHub Issues:** [Submit an issue](https://github.com/reachkamrul/bambu-lab-cloud-bridge/issues)
- **Email:** reachkamrul@gma.com

## 🎉 Success Stories

**We'd love to hear from you!**

Successfully set this up? Share your story!
- Post a screenshot with #BambuLabCloudBridge
- Write a review or testimonial
- Help other beginners in the issues section

---

<p align="center">
  <strong>Made with ❤️ for the 3D printing community</strong>
  <br>
  <em>Last updated: January 30, 2026</em>
  <br><br>
  <a href="#-bambu-lab-cloud-bridge---complete-setup-guide">Back to Top ⬆️</a>
</p>

---

**⭐ If this guide helped you, please star this repository! ⭐**
