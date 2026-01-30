# 🚀 Complete Beginner's Guide: Bambu Lab Printer Cloud Bridge Setup

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Docker](https://img.shields.io/badge/Docker-Required-blue.svg)](https://www.docker.com/)
[![Oracle Cloud](https://img.shields.io/badge/Oracle%20Cloud-Free%20Tier-red.svg)](https://www.oracle.com/cloud/free/)

> **A complete step-by-step guide to remotely control your Bambu Lab 3D Printer from anywhere in the world using Oracle Cloud Free Tier and Bambuddy.**

---

## 📋 Table of Contents

- [What This Guide Does](#-what-this-guide-does)
- [Who Is This For?](#-who-is-this-for)
- [What You'll Need](#-what-youll-need)
- [How It Works (Simple Explanation)](#-how-it-works-simple-explanation)
- [Prerequisites](#-prerequisites)
- [Part 1: Understanding the Basics](#-part-1-understanding-the-basics)
- [Part 2: Setting Up Oracle Cloud Server](#-part-2-setting-up-oracle-cloud-server)
- [Part 3: Configuring Your Home Network](#-part-3-configuring-your-home-network)
- [Part 4: Configuring Your Bambu Lab Printer](#-part-4-configuring-your-bambu-lab-printer)
- [Part 5: Installing Bambuddy on Your Server](#-part-5-installing-bambuddy-on-your-server)
- [Part 6: Testing and Verification](#-part-6-testing-and-verification)
- [Troubleshooting](#-troubleshooting)
- [FAQ](#-faq)
- [Security Best Practices](#-security-best-practices)
- [Advanced Features](#-advanced-features)
- [Contributing](#-contributing)

---

## 🎯 What This Guide Does

This guide helps you set up **remote control** for your Bambu Lab 3D printer so you can:
- ✅ Monitor your prints from anywhere in the world
- ✅ Start, stop, and pause prints remotely
- ✅ View live camera feed from your printer
- ✅ Manage print files and download timelapses
- ✅ Bypass regional restrictions on Bambu Lab Cloud
- ✅ Avoid ISP limitations (CG-NAT) that block remote access

**All for FREE** using Oracle Cloud's permanent free tier! 🎉

---

## 👥 Who Is This For?

This guide is designed for **complete beginners** who:
- ❌ Have **never used** Linux, Docker, or cloud servers
- ❌ Don't know what MQTT, SSH, or port forwarding means
- ✅ Own a Bambu Lab printer (A1, A1 Mini, P1P, P1S, X1C, or X1E)
- ✅ Want to control their printer remotely
- ✅ Are willing to follow step-by-step instructions carefully

**Don't worry if you don't understand the technical terms!** Every step will be explained in simple language with screenshots.

---

## 🛠️ What You'll Need

### Hardware Requirements
1. **A Bambu Lab 3D Printer** (any model: A1, A1 Mini, P1P, P1S, X1C, X1E)
2. **A Wi-Fi Router** at home (any brand - TP-Link, Asus, Netgear, etc.)
3. **A Computer** (Windows, Mac, or Linux) to set things up
4. **Stable Internet Connection** at home and on your phone/computer

### Software Requirements (All Free!)
1. **Oracle Cloud Account** (Free Tier - we'll create this together)
2. **PuTTY** (for Windows users) or Terminal (for Mac/Linux users)
3. **Web Browser** (Chrome, Firefox, or Edge)

### Knowledge Requirements
- ✅ Ability to read and follow instructions
- ✅ Basic computer skills (opening programs, copying/pasting text)
- ✅ Access to your router's admin panel (we'll show you how)

**Time Required:** 1-2 hours for first-time setup

---

## 🧠 How It Works (Simple Explanation)

### The Problem
Your Bambu Lab printer is at home. You're at work or traveling. Your internet provider uses something called "CG-NAT" which blocks you from connecting to devices at home from the outside world.

### The Solution
We'll create a "bridge" using a free cloud server that sits between you and your printer:

```
┌─────────────┐         ┌──────────────────┐         ┌─────────────────┐
│   You on    │────────▶│  Oracle Cloud    │────────▶│  Your Printer   │
│  Your Phone │◀────────│  Server (Bridge) │◀────────│    at Home      │
└─────────────┘         └──────────────────┘         └─────────────────┘
   Anywhere in              Free Forever!              Connected to Wi-Fi
    the World
```

**In Simple Terms:**
- The cloud server acts as a "middleman"
- You connect to the server from anywhere
- The server talks to your printer at home
- Everything happens automatically!

---

## 📚 Prerequisites

Before we start, let's understand some basic terms you'll encounter:

### 🔑 Key Terms Explained

| Term | Simple Explanation | Example |
|------|-------------------|---------|
| **IP Address** | Like a phone number for devices on the internet | `192.168.0.97` or `123.45.67.89` |
| **Port** | Like an apartment number - tells which "door" to use | `8883`, `2021`, `990` |
| **SSH** | A secure way to type commands into a remote computer | Like remote desktop, but text-only |
| **Docker** | A tool that packages software so it runs anywhere | Like a self-contained app installer |
| **MQTT** | A messaging system your printer uses to communicate | Think of it like printer's text messages |
| **Port Forwarding** | Tells your router where to send incoming connections | Like a receptionist directing calls |
| **CG-NAT** | A system ISPs use that blocks you from accessing home devices remotely | The problem we're solving |
| **Static IP** | An IP address that never changes | Like a permanent phone number |
| **LAN** | Your local home network | All devices connected to your Wi-Fi |
| **WAN** | The wider internet outside your home | Everything beyond your router |

Don't worry if these don't make complete sense yet - they will as we go through the steps!

---

## 📖 Part 1: Understanding the Basics

### What is Bambuddy?

**Bambuddy** is a free, open-source web application that lets you control your Bambu Lab printer through a clean web interface. It's like the official Bambu Handy app, but:
- ✅ You host it yourself (full privacy)
- ✅ Works from any browser
- ✅ No regional restrictions
- ✅ No dependence on Bambu Lab's cloud servers

### What is Oracle Cloud Free Tier?

Oracle offers a **permanent free tier** that includes:
- 🎁 4 CPU cores (Ampere ARM processors)
- 🎁 24 GB of RAM
- 🎁 200 GB of storage
- 🎁 Unlimited bandwidth (10 Mbps)
- 🎁 **FREE FOREVER** (no credit card charges, ever!)

This is more than enough to run Bambuddy and control multiple printers!

### Architecture Overview

Here's what we'll build:

```
Internet
   ↓
Oracle Cloud Server (Public IP: xxx.xxx.xxx.xxx)
   ↓ (Running Bambuddy on port 8000)
   ↓
Your Home Router (Public IP: yyy.yyy.yyy.yyy)
   ↓ (Port Forwarding: 8883, 2021, 990)
   ↓
Your Bambu Lab Printer (Local IP: 192.168.0.97)
```

**Data Flow:**
1. You open a browser and visit `http://your-server-ip:8000`
2. Bambuddy (on the server) connects to your printer via your home IP
3. Your router forwards the connection to your printer
4. Printer sends data back through the same route

---

## 🌐 Part 2: Setting Up Oracle Cloud Server

### Step 1: Create an Oracle Cloud Account

1. **Go to Oracle Cloud Free Tier Page**
   - Visit: https://www.oracle.com/cloud/free/
   - Click **"Start for free"** button

2. **Fill in Your Information**
   - **Email:** Use your real email (you'll need to verify it)
   - **Country:** Select your country
   - **Cloud Account Name:** Choose a unique name (e.g., `my3dprinting`)
     - This will be part of your login URL
     - Can only contain letters and numbers

3. **Choose Account Type**
   - Select **"Individual"** (not company)

4. **Verify Your Email**
   - Check your email inbox
   - Click the verification link
   - Return to the signup page

5. **Enter Personal Details**
   - Full name, address, phone number
   - **Credit Card Verification Required** ⚠️
     - Oracle requires this to prevent bot signups
     - **YOU WILL NOT BE CHARGED** unless you manually upgrade
     - Free tier resources will NEVER incur charges
     - They will charge $1 for verification and immediately refund it

6. **Complete Phone Verification**
   - Enter your mobile number
   - Enter the SMS code you receive

7. **Wait for Account Approval**
   - Usually takes 5-15 minutes
   - You'll receive an email when ready

### Step 2: Create Your Virtual Machine (VM)

Once your account is approved, log into the Oracle Cloud Console.

1. **Access the Cloud Console**
   - Go to: https://cloud.oracle.com
   - Click **"Sign in to Cloud"**
   - Enter your **Cloud Account Name** (from Step 1)
   - Click **"Next"**
   - Enter your email and password

2. **Navigate to Compute Instances**
   - From the dashboard, click the **hamburger menu** (☰) in the top left
   - Click **"Compute"** → **"Instances"**

3. **Create a New Instance**
   - Click the **"Create Instance"** button
   
4. **Configure the Instance - Basic Settings**
   
   **Name your instance:**
   - Enter a name: `bambuddy-server` (or anything you like)
   
   **Placement:**
   - Leave as default (usually auto-selected)
   
   **Image and Shape:**
   - Click **"Change Image"**
   - Select **"Ubuntu"**
   - Choose **"Ubuntu 24.04"** (or latest LTS version)
   - Click **"Select Image"**

5. **Configure the Instance - Shape (CPU & Memory)**
   
   - Click **"Change Shape"**
   - Select **"Ampere"** (this is the free ARM processor)
   - Choose **"VM.Standard.A1.Flex"**
   - Set resources:
     - **OCPU count:** `4` (max free tier)
     - **Memory (GB):** `24` (max free tier)
   - Click **"Select Shape"**

6. **Configure Networking**
   
   **Virtual Cloud Network (VCN):**
   - Leave **"Create new virtual cloud network"** selected
   - VCN Name: `bambuddy-vcn` (or auto-generated name is fine)
   
   **Subnet:**
   - Leave **"Create new public subnet"** selected
   
   **Public IP Address:**
   - Select **"Assign a public IPv4 address"** ✅ (VERY IMPORTANT!)

7. **Add SSH Keys** 🔑
   
   This is how you'll securely access your server. Oracle gives you two options:
   
   **Option A: Generate SSH Keys (Easier for Beginners)**
   - Select **"Generate a key pair for me"**
   - Click **"Save Private Key"** - save this file somewhere safe!
   - Click **"Save Public Key"** - optional but recommended
   - **IMPORTANT:** Keep the private key file safe - you'll need it to access your server!
   
   **Option B: Use Your Own SSH Keys (If you already have them)**
   - Select **"Upload public key files"**
   - Upload your `.pub` public key file

8. **Configure Boot Volume**
   - Leave defaults (50 GB is more than enough)

9. **Create the Instance**
   - Click **"Create"** button at the bottom
   - Wait 2-3 minutes for the instance to provision
   - Status will change from "PROVISIONING" to "RUNNING" (green)

10. **Note Your Public IP Address** 📝
    - Once running, you'll see a **"Public IP Address"** on the instance details page
    - **COPY THIS IP ADDRESS** - you'll need it many times!
    - Example: `xxx.xxx.xxx.xxx`

### Step 3: Configure Firewall (Security List)

Your server has a firewall that blocks all incoming connections by default. We need to open specific ports.

1. **Go to Your VCN**
   - From the instance details page, click on your **VCN name** (under "Primary VNIC")
   - Or: Hamburger menu → **Networking** → **Virtual Cloud Networks**

2. **Open Security Lists**
   - Click on your VCN name
   - On the left sidebar, click **"Security Lists"**
   - Click on **"Default Security List for [your-vcn-name]"**

3. **Add Ingress Rules**
   
   Click **"Add Ingress Rules"** and add these rules ONE BY ONE:

   **Rule 1: Bambuddy Web Interface**
   - **Source CIDR:** `0.0.0.0/0` (allows connections from anywhere)
   - **IP Protocol:** `TCP`
   - **Source Port Range:** Leave blank
   - **Destination Port Range:** `8000`
   - **Description:** `Bambuddy Web Interface`
   - Click **"Add Ingress Rules"**

   **Rule 2: Printer MQTT Communication**
   - **Source CIDR:** `0.0.0.0/0`
   - **IP Protocol:** `TCP`
   - **Destination Port Range:** `8883`
   - **Description:** `Bambu MQTT`
   - Click **"Add Ingress Rules"**

   **Rule 3: Printer Camera Stream**
   - **Source CIDR:** `0.0.0.0/0`
   - **IP Protocol:** `TCP`
   - **Destination Port Range:** `2021`
   - **Description:** `Bambu Camera TCP`
   - Click **"Add Ingress Rules"**

   **Rule 4: Printer Camera Stream (UDP)**
   - **Source CIDR:** `0.0.0.0/0`
   - **IP Protocol:** `UDP`
   - **Destination Port Range:** `2021`
   - **Description:** `Bambu Camera UDP`
   - Click **"Add Ingress Rules"**

   **Rule 5: Printer FTP**
   - **Source CIDR:** `0.0.0.0/0`
   - **IP Protocol:** `TCP`
   - **Destination Port Range:** `990`
   - **Description:** `Bambu FTP`
   - Click **"Add Ingress Rules"**

   > **Security Note:** Using `0.0.0.0/0` allows connections from any IP. For better security, you can replace this with your home's public IP address (find it at https://whatismyip.com). However, if your home IP changes, you'll need to update this rule.

### Step 4: Connect to Your Server via SSH

Now let's connect to your server and set it up!

#### For Windows Users (Using PuTTY)

1. **Download PuTTY**
   - Go to: https://www.putty.org/
   - Download the 64-bit installer
   - Install PuTTY

2. **Convert Your Private Key**
   - Open **PuTTYgen** (comes with PuTTY)
   - Click **"Load"**
   - Change file type to **"All Files (*.*)"**
   - Select the private key file you downloaded from Oracle
   - Click **"Save private key"**
   - Save it as `oracle-key.ppk`

3. **Connect with PuTTY**
   - Open **PuTTY**
   - **Host Name:** `ubuntu@YOUR_SERVER_IP`
     - Replace `YOUR_SERVER_IP` with the IP from Oracle
     - Example: `ubuntu@123.45.67.89`
   - **Port:** `22`
   - **Connection Type:** `SSH`
   
   - In the left sidebar:
     - Go to **Connection** → **SSH** → **Auth** → **Credentials**
     - Click **"Browse"** next to "Private key file"
     - Select your `oracle-key.ppk` file
   
   - Go back to **Session** (top of left sidebar)
   - **Saved Sessions:** Type `bambuddy-server`
   - Click **"Save"** (so you don't have to configure this again)
   - Click **"Open"**

4. **First Connection Warning**
   - You'll see a security alert about the host key
   - Click **"Accept"** (this is normal for first connection)

5. **You're Connected!**
   - You'll see a command prompt like: `ubuntu@bambuddy-server:~$`
   - Congratulations! You're now controlling your cloud server!

#### For Mac/Linux Users (Using Terminal)

1. **Open Terminal**
   - Mac: Press `Cmd + Space`, type "Terminal", press Enter
   - Linux: Press `Ctrl + Alt + T`

2. **Set Permissions on Your Private Key**
   ```bash
   chmod 400 ~/Downloads/ssh-key-*.key
   ```
   (Replace the path with wherever you saved the key)

3. **Connect to Your Server**
   ```bash
   ssh -i ~/Downloads/ssh-key-*.key ubuntu@YOUR_SERVER_IP
   ```
   - Replace `ssh-key-*.key` with your actual key filename
   - Replace `YOUR_SERVER_IP` with your Oracle Cloud IP

4. **First Connection Warning**
   - Type `yes` and press Enter when asked about fingerprint

5. **You're Connected!**
   - You'll see a command prompt like: `ubuntu@bambuddy-server:~$`

---

## 🏠 Part 3: Configuring Your Home Network

Now we need to prepare your home network to accept connections from the cloud server.

### Step 1: Understanding Your Network

Your home network looks like this:

```
Internet → Your ISP → Router → Your Devices (Printer, Phone, Laptop)
```

We need to:
1. Make sure your router has a **Real Public IP** (not CG-NAT)
2. Give your printer a **Static IP** (so it doesn't change)
3. Set up **Port Forwarding** (so internet traffic reaches your printer)

### Step 2: Check If You Have CG-NAT

**CG-NAT (Carrier-Grade NAT)** is a system ISPs use that prevents you from hosting services at home. We need to bypass this.

1. **Find Your Router's WAN IP**
   - Log into your router's admin panel
   - Look for **"Status"**, **"Internet Status"**, or **"WAN"** section
   - Find your **"WAN IP Address"** or **"Public IP"**
   - Write it down: `___________________`

2. **Check Your Real Public IP**
   - On your computer/phone, visit: https://whatismyip.com
   - Write down the IP it shows: `___________________`

3. **Compare the Two IPs**
   
   - **✅ If they MATCH:** You have a real public IP! Continue to Step 3.
   
   - **❌ If they DON'T MATCH (or WAN IP starts with 10.x.x.x or 100.x.x.x):** You have CG-NAT. Follow the fix below.

#### Fixing CG-NAT (If Needed)

You need to contact your ISP and request a **Real Public IP Address** (also called Static IP).

**How to contact your ISP:**
1. Call their customer service number
2. Say: *"I need a Real Public IP address for hosting services at home"*
3. They may ask why - say: *"For remote access to my home devices"*
4. Some ISPs charge $5-10/month for this - decide if it's worth it
5. After they enable it, restart your router and check again

**Alternative if ISP won't help:**
- Use a VPN service like Tailscale or ZeroTier (not covered in this guide)
- Use Oracle Cloud reverse proxy (advanced - not covered here)

### Step 3: Access Your Router's Admin Panel

Every router brand has a different interface. Here are common methods:

**Common Router Login Addresses:**
- **TP-Link:** `http://192.168.0.1` or `http://tplinkwifi.net`
- **Asus:** `http://192.168.1.1` or `http://router.asus.com`
- **Netgear:** `http://192.168.1.1` or `http://routerlogin.net`
- **Linksys:** `http://192.168.1.1` or `http://myrouter.local`
- **D-Link:** `http://192.168.0.1`
- **Huawei:** `http://192.168.8.1` or `http://192.168.1.1`

**Steps:**
1. Connect to your Wi-Fi
2. Open a web browser
3. Type the router address from above
4. Enter username/password
   - Common defaults: `admin/admin`, `admin/password`, or printed on router label
5. If you forgot your password, you may need to factory reset the router (press the reset button for 10 seconds)

### Step 4: Find Your Printer's Current IP and MAC Address

We need to find your printer on the network.

**Method 1: From Your Printer Screen (Easiest)**
1. On your Bambu Lab printer, tap the screen
2. Go to **Settings** → **Network** (or **WLAN**)
3. You'll see:
   - **IP Address:** `192.168.x.xxx` - Write this down! 📝
   - **MAC Address:** `XX:XX:XX:XX:XX:XX` - Write this down! 📝

**Method 2: From Router (If screen doesn't show it)**
1. In your router admin panel, look for:
   - **"Connected Devices"**
   - **"Device List"**
   - **"DHCP Client List"**
   - **"Attached Devices"**
2. Find a device named something like:
   - `Bambu-Lab`
   - `A1-XXXXX`
   - `send`
3. Note its **IP Address** and **MAC Address**

### Step 5: Assign a Static IP to Your Printer

We need to ensure your printer always gets the same IP address.

#### For TP-Link Routers

1. Log into router (`192.168.0.1`)
2. Go to **Advanced** → **Network** → **DHCP Server**
3. Click on **"Address Reservation"** tab
4. Click **"Add"** or **"+"** button
5. Fill in:
   - **MAC Address:** (Your printer's MAC from Step 4)
   - **Reserved IP Address:** `192.168.0.97` (or any IP in your network range)
   - **Status:** `Enabled`
6. Click **"Save"**
7. Restart your printer (power off and on) to get the new IP

#### For Other Routers (General Instructions)

Look for these menu options:
- **"IP & MAC Binding"**
- **"DHCP Reservation"**
- **"Static IP Assignment"**
- **"Address Reservation"**

Then assign your printer's MAC address to a specific IP (e.g., `192.168.0.97` or `192.168.1.97`).

**Verify:**
- After restarting the printer, check its IP on the screen
- It should now show your static IP

### Step 6: Set Up Port Forwarding

Port forwarding tells your router: *"When someone connects to these ports from the internet, send that traffic to my printer."*

#### For TP-Link Routers

1. Log into router
2. Go to **Advanced** → **NAT Forwarding** → **Port Forwarding** (or **Virtual Servers**)
3. Click **"Add"** to create a new rule

**Create these 5 rules:**

**Rule 1: MQTT Communication**
- **Service Name:** `Bambu-MQTT`
- **External Port:** `8883`
- **Internal IP:** `192.168.0.97` (your printer's static IP)
- **Internal Port:** `8883`
- **Protocol:** `TCP`
- **Status:** `Enabled`
- Click **"Save"**

**Rule 2: Camera Stream (TCP)**
- **Service Name:** `Bambu-Camera-TCP`
- **External Port:** `2021`
- **Internal IP:** `192.168.0.97`
- **Internal Port:** `2021`
- **Protocol:** `TCP`
- **Status:** `Enabled`
- Click **"Save"**

**Rule 3: Camera Stream (UDP)**
- **Service Name:** `Bambu-Camera-UDP`
- **External Port:** `2021`
- **Internal IP:** `192.168.0.97`
- **Internal Port:** `2021`
- **Protocol:** `UDP`
- **Status:** `Enabled`
- Click **"Save"**

**Rule 4: FTP Transfer**
- **Service Name:** `Bambu-FTP`
- **External Port:** `990`
- **Internal IP:** `192.168.0.97`
- **Internal Port:** `990`
- **Protocol:** `TCP`
- **Status:** `Enabled`
- Click **"Save"**

**Rule 5: Camera Stream (ALL)** - Some routers need this instead of separate TCP/UDP
- **Service Name:** `Bambu-Camera-ALL`
- **External Port:** `2021`
- **Internal IP:** `192.168.0.97`
- **Internal Port:** `2021`
- **Protocol:** `ALL` or `TCP/UDP`
- **Status:** `Enabled`
- Click **"Save"**

#### For Other Routers

Look for menu options like:
- **"Port Forwarding"**
- **"Virtual Server"**
- **"NAT Forwarding"**
- **"Gaming"** or **"Applications"**

Create the same 5 rules as above with:
- External/Service Port → `8883`, `2021`, or `990`
- Internal/Server IP → Your printer's static IP
- Internal/Server Port → Same as external port
- Protocol → TCP, UDP, or ALL as specified

**Port Forwarding Table Summary:**

| Service Name | External Port | Internal IP | Internal Port | Protocol |
|--------------|---------------|-------------|---------------|----------|
| Bambu-MQTT | 8883 | 192.168.0.97 | 8883 | TCP |
| Bambu-Camera-TCP | 2021 | 192.168.0.97 | 2021 | TCP |
| Bambu-Camera-UDP | 2021 | 192.168.0.97 | 2021 | UDP |
| Bambu-FTP | 990 | 192.168.0.97 | 990 | TCP |

---

## 🖨️ Part 4: Configuring Your Bambu Lab Printer

Your printer needs to be set to **LAN Only Mode** and **Developer Mode** to work with Bambuddy.

### Step 1: Enable LAN Only Mode

1. **On your printer's touchscreen:**
   - Tap anywhere to wake the screen
   - Tap the **Settings** icon (gear icon)
   - Scroll down and tap **"Network"** or **"WLAN"**
   - Find **"LAN Only Mode"**
   - Toggle it to **ON** (switch turns blue/green)

**What this does:** Forces the printer to only communicate over your local network, not through Bambu Lab's cloud servers.

### Step 2: Enable Developer Mode

1. **Still in Settings → Network:**
   - Scroll all the way to the bottom
   - You'll see **"Developer Mode"** (might be hidden at very bottom)
   - Toggle it to **ON**

**What this does:** Allows third-party software (like Bambuddy) to communicate with your printer via MQTT.

⚠️ **IMPORTANT:** If Developer Mode is OFF, your printer will not respond to Bambuddy!

### Step 3: Get Your Printer's Access Code

You need a special password to authenticate with your printer.

1. **Still on the printer screen:**
   - Go to **Settings** → **Network**
   - Look for **"Access Code"** or **"Serial Number"**
   - You'll see an 8-character code (letters and numbers)
   - **Write this down:** `________________` 📝

Alternative way to find it:
- Open the **Bambu Handy** app on your phone
- Go to your printer settings
- Look for **"Access Code"** or **"LAN Access Code"**

**This code is like a password for your printer - keep it safe!**

### Step 4: Note Your Printer's Serial Number

1. On printer screen: **Settings** → **About** (or **Device Information**)
2. Find **"Serial Number"** (format: `01PXX00A00XXXXX`)
3. **Write this down:** `________________` 📝

You'll need this to add the printer to Bambuddy.

---

## 🐳 Part 5: Installing Bambuddy on Your Server

Now let's install Docker and run Bambuddy on your Oracle Cloud server!

### Step 1: Update Your Server

First, let's make sure your server is up to date.

**In your SSH terminal (PuTTY or Terminal), type these commands one by one:**

```bash
sudo apt update
```
Press Enter, wait for it to complete.

```bash
sudo apt upgrade -y
```
Press Enter, wait for it to complete (may take 2-5 minutes).

**What this does:** Updates all software on your server to the latest versions.

### Step 2: Install Docker

Docker is the tool that will run Bambuddy in a container.

**Run this command:**

```bash
curl -fsSL https://get.docker.com -o get-docker.sh && sudo sh get-docker.sh
```

**What this does:** Downloads and installs Docker automatically.

Wait for it to complete (1-2 minutes). You'll see lots of text scrolling by - this is normal!

**Add your user to the Docker group:**

```bash
sudo usermod -aG docker $USER
```

**Apply the changes:**

```bash
newgrp docker
```

**Verify Docker is installed:**

```bash
docker --version
```

You should see something like: `Docker version 24.0.7, build afdd53b`

### Step 3: Configure the Server Firewall (iptables)

Your server has an internal firewall (iptables) that also blocks traffic. We need to open the same ports.

**Run these commands one by one:**

```bash
sudo iptables -I INPUT 1 -p tcp --dport 8883 -j ACCEPT
```

```bash
sudo iptables -I INPUT 1 -p tcp --dport 2021 -j ACCEPT
```

```bash
sudo iptables -I INPUT 1 -p udp --dport 2021 -j ACCEPT
```

```bash
sudo iptables -I INPUT 1 -p tcp --dport 990 -j ACCEPT
```

```bash
sudo iptables -I INPUT 1 -p tcp --dport 8000 -j ACCEPT
```

**Make the firewall rules permanent:**

```bash
sudo apt install iptables-persistent -y
```

When asked about saving current rules:
- Press **Tab** to highlight **"Yes"**
- Press **Enter**
- Do this for both IPv4 and IPv6 prompts

**Save the rules:**

```bash
sudo netfilter-persistent save
```

**What this does:** Opens the necessary ports in the server's firewall so traffic can reach Bambuddy and your printer.

### Step 4: Create a Directory for Bambuddy

We need a folder to store Bambuddy's configuration and data.

```bash
mkdir -p ~/bambuddy
```

```bash
cd ~/bambuddy
```

**What this does:** Creates a folder called `bambuddy` in your home directory and navigates into it.

### Step 5: Create the Docker Compose File

Now we'll create a configuration file that tells Docker how to run Bambuddy.

**Create the file:**

```bash
nano docker-compose.yml
```

This opens a text editor. **Copy and paste this ENTIRE configuration:**

```yaml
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
```

**Important notes:**
- Change `TZ=Asia/Dhaka` to your timezone if you're not in Bangladesh
  - Find your timezone: https://en.wikipedia.org/wiki/List_of_tz_database_time_zones
  - Examples: `America/New_York`, `Europe/London`, `Asia/Tokyo`, `Australia/Sydney`

**Save and exit:**
- Press `Ctrl + X`
- Press `Y` (for yes)
- Press `Enter`

**What this does:** Creates a configuration file that Docker will use to download and run Bambuddy.

### Step 6: Start Bambuddy

Now let's start Bambuddy!

```bash
docker compose up -d
```

**What this does:**
- Downloads the Bambuddy software (first time only - may take 2-3 minutes)
- Starts it in the background
- `-d` means "detached mode" (runs in background)

**You should see:**
```
[+] Running 2/2
 ✔ Network bambuddy_default  Created
 ✔ Container bambuddy        Started
```

**Check if it's running:**

```bash
docker ps
```

You should see a line with `bambuddy` and status `Up X seconds`.

### Step 7: Access Bambuddy Web Interface

🎉 **Bambuddy is now running!** Let's access it.

1. **Open your web browser**
2. **Go to:** `http://YOUR_SERVER_IP:8000`
   - Replace `YOUR_SERVER_IP` with your Oracle Cloud server IP
   - Example: `http://123.45.67.89:8000`

3. **You should see the Bambuddy setup page!**

If you see a "Connection Refused" or "Can't reach this page" error:
- Wait 30 seconds and try again (Bambuddy might still be starting)
- Double-check your server IP
- Make sure you added `:8000` at the end
- Check the troubleshooting section

### Step 8: First-Time Bambuddy Setup

When you first access Bambuddy, you'll need to create an admin account.

1. **Create Admin Account**
   - **Username:** Choose a username (e.g., `admin`)
   - **Password:** Choose a strong password
   - Click **"Create Account"** or **"Register"**

2. **Login**
   - Enter your username and password
   - Click **"Login"**

3. **You're in the Bambuddy Dashboard!** 🎊

### Step 9: Add Your Printer to Bambuddy

Now let's connect your printer!

1. **In Bambuddy, click "Add Printer"** (or **"+"** button)

2. **Enter Printer Details:**
   
   **Printer Name:**
   - Enter a friendly name: `My Bambu A1` (or whatever you like)
   
   **Printer IP Address:**
   - Enter your **HOME PUBLIC IP** (the one from https://whatismyip.com)
   - **NOT** your printer's local IP
   - **NOT** your server IP
   - Example: `123.45.67.89` (this will be YOUR home IP, different from server)
   
   **Access Code:**
   - Enter the 8-character code from your printer (from Part 4, Step 3)
   - Example: `12345678`
   
   **Serial Number:**
   - Enter your printer's serial number (from Part 4, Step 4)
   - Example: `01PXX00A00XXXXX`
   
   **Printer Model:**
   - Select your printer model from dropdown (A1, A1 Mini, P1P, P1S, X1C, etc.)

3. **Click "Add" or "Save"**

4. **Wait for Connection**
   - Bambuddy will try to connect to your printer
   - This may take 10-30 seconds
   - You should see a **green "Connected"** status or checkmark

5. **If it shows "Disconnected" or "Error":**
   - Check the Troubleshooting section below
   - Verify your home public IP is correct
   - Verify port forwarding is set up correctly
   - Verify printer Developer Mode is ON

---

## ✅ Part 6: Testing and Verification

Let's make sure everything works!

### Test 1: Basic Connection

1. In Bambuddy, go to your printer's page
2. You should see:
   - ✅ **Status:** Connected (green)
   - ✅ **Temperature:** Current bed/nozzle temperatures
   - ✅ **Current Task:** Idle or current print job

If you see all of this - **SUCCESS!** Your basic connection works!

### Test 2: Camera Stream

1. In Bambuddy, find the **"Camera"** tab or section
2. Click to view the camera stream
3. You should see your printer's camera feed
   - Note: A1 camera is low FPS (~0.5 FPS), so it updates slowly
   - First load may take 5-10 seconds

**If camera doesn't work:**
- Verify port 2021 is forwarded for both TCP and UDP
- Click "Reconnect" in Bambuddy
- Check printer camera is enabled in printer settings

### Test 3: Remote Control

Let's try controlling the printer remotely!

1. **Test from Outside Your Home Network**
   - Disconnect from your home Wi-Fi
   - Connect to mobile data (4G/5G)
   - Or visit a friend's house / coffee shop with Wi-Fi
   
2. **Access Bambuddy**
   - Open browser on your phone/laptop
   - Go to: `http://YOUR_SERVER_IP:8000`
   - Login with your credentials

3. **Try Basic Commands**
   - Turn on/off the printer light
   - View temperatures
   - View camera (if printer is on)

**If it works from outside your home network - you're done! 🎉**

### Test 4: Start a Print (Optional)

1. **Upload a 3MF file** to Bambuddy (or use one from the printer's SD card)
2. **Start a small test print**
3. **Monitor it remotely** from your phone
4. **Pause/Resume** to test controls

---

## 🔧 Troubleshooting

### Problem: Can't Access Bambuddy (`http://SERVER_IP:8000`)

**Possible Causes:**

1. **Bambuddy not running**
   ```bash
   docker ps
   ```
   If you don't see `bambuddy` in the list:
   ```bash
   cd ~/bambuddy
   docker compose up -d
   ```

2. **Firewall blocking port 8000**
   - Check Oracle Security List has port 8000 open (Part 2, Step 3)
   - Check iptables has port 8000 open (Part 5, Step 3)

3. **Wrong IP address**
   - Make sure you're using the PUBLIC IP from Oracle Cloud
   - Not your home IP
   - Not a private IP like 192.168.x.x

4. **Browser cache**
   - Try in incognito/private mode
   - Try a different browser
   - Clear browser cache

### Problem: Printer Shows "Disconnected" in Bambuddy

**Check these in order:**

1. **Verify Developer Mode is ON**
   - Printer screen → Settings → Network
   - Developer Mode = ON
   - LAN Only Mode = ON

2. **Verify correct home public IP**
   - Go to https://whatismyip.com from your HOME network
   - Compare to the IP you entered in Bambuddy
   - If different, update Bambuddy with correct IP

3. **Verify port forwarding**
   - Log into router
   - Check port forwarding rules exist for 8883, 2021, 990
   - Rules point to correct printer IP (192.168.0.97 or whatever you set)

4. **Verify printer IP hasn't changed**
   - Check printer screen → Settings → Network → IP Address
   - Should match your static IP
   - If changed, either:
     - Update router's static IP binding
     - Or update port forwarding rules to new IP

5. **Verify access code**
   - Check printer → Settings → Network → Access Code
   - Compare to what you entered in Bambuddy
   - Re-enter if needed

6. **Test port connectivity**
   - From your server, test if port is reachable:
   ```bash
   nc -zv YOUR_HOME_PUBLIC_IP 8883
   ```
   Should say "succeeded" or "open"

### Problem: Camera Not Working

1. **Camera takes 5-10 seconds to load** - This is normal for first connection

2. **Camera shows black screen**
   - Printer must be powered on
   - Check printer Settings → Enable camera

3. **Camera disconnects after a few seconds**
   - Click "Reconnect" in Bambuddy
   - Verify port 2021 is forwarded for BOTH TCP and UDP
   - Some routers need separate rules for each protocol

4. **Camera very slow / laggy**
   - A1/A1 Mini cameras are 0.5 FPS (very slow) - this is normal
   - P1/X1 cameras are faster

### Problem: Home IP Changed (Lost Connection After Working)

If your ISP doesn't give you a truly static IP, your home public IP may change occasionally.

**Quick Fix:**
1. Check your current home IP: https://whatismyip.com
2. In Bambuddy, edit printer settings
3. Update the IP address to new one
4. Save

**Permanent Fix (Advanced):**
- Set up Dynamic DNS (DDNS) on your router
- Or pay your ISP for a static IP

### Problem: "Connection Timed Out" When Adding Printer

1. **Wait longer** - First connection can take 30-60 seconds

2. **Check all previous steps:**
   - Developer Mode ON
   - LAN Only Mode ON
   - Port forwarding correct
   - Firewall rules correct
   - Using correct home public IP

3. **Test from server:**
   ```bash
   telnet YOUR_HOME_PUBLIC_IP 8883
   ```
   Should connect. If "Connection refused" = port forwarding issue.

### Problem: "Permission Denied" When Running Docker Commands

**Solution:**
```bash
sudo usermod -aG docker $USER
newgrp docker
```

Then try your command again.

### Problem: Docker Compose Command Not Found

**Install Docker Compose:**
```bash
sudo apt install docker-compose-plugin -y
```

### Problem: Can't SSH into Server

1. **Check your private key path** - make sure you're using the correct `.ppk` (Windows) or `.key` (Mac/Linux) file

2. **Verify instance is running** - in Oracle Cloud console, instance should show "RUNNING" in green

3. **Check you're using correct IP** - use the PUBLIC IP from Oracle, not private IP

4. **Check SSH port is open** - Oracle opens port 22 by default, but verify in Security List

### Getting More Help

If you're still stuck:

1. **Check Bambuddy logs:**
   ```bash
   docker logs bambuddy
   ```
   Copy any error messages

2. **Check system logs:**
   ```bash
   sudo journalctl -xe
   ```

3. **Ask for help:**
   - Bambuddy GitHub Issues: https://github.com/Maziggy/Bambuddy/issues
   - Reddit: r/BambuLab
   - Include:
     - Your printer model
     - Error messages
     - What you've tried
     - Logs from step 1

---

## ❓ FAQ

### Is this safe? Can hackers access my printer?

**Security measures in place:**
- Only specific ports are open (8883, 2021, 990, 8000)
- Access code required for printer authentication
- Bambuddy requires login credentials
- No sensitive data stored on printer

**To make it more secure:**
- Use strong passwords for Bambuddy
- Limit Oracle Security List to your home IP only (instead of `0.0.0.0/0`)
- Regularly update your server (`sudo apt update && sudo apt upgrade`)

### Will this work with multiple printers?

**Yes!** Bambuddy supports multiple printers.

**Setup:**
1. Set up port forwarding for each printer on different external ports
   - Printer 1: 8883, 2021, 990 → 192.168.0.97
   - Printer 2: 8884, 2022, 991 → 192.168.0.98
2. Add each printer in Bambuddy with its respective IP and port

Or use the same ports if printers are at different locations (different public IPs).

### Does this cost money?

**Ongoing Costs:**
- ✅ **Oracle Cloud Server:** FREE (forever, no charges)
- ✅ **Bambuddy Software:** FREE (open source)
- ❓ **Real Public IP from ISP:** Usually free, some ISPs charge $5-10/month
- ✅ **Electricity:** Minimal (printer already uses power)

**One-time Costs:**
- None!

**Total: $0-10 per month**

### Can I use this if I have multiple locations (home + office)?

**Yes!** Each location needs:
- Its own real public IP
- Port forwarding set up on its router
- Add each location's printer to Bambuddy separately

### What happens if my internet goes down?

**At home:**
- You can still control printer locally via Bambu Handy app
- Bambuddy won't work until internet is restored

**At the server:**
- You can't access Bambuddy
- Printer continues any active print job
- Access resumes when internet is restored

### Can I turn off my computer and still use this?

**Yes!** Once set up:
- Oracle Cloud server runs 24/7 (doesn't need your computer)
- Printer stays connected to Wi-Fi
- You can control from any device (phone, tablet, friend's laptop)

### Will this slow down my internet?

**No.** Bandwidth usage:
- Camera stream: ~0.5-1 Mbps (only when viewing)
- MQTT commands: <1 KB/s (negligible)
- File uploads: Only when you upload a new print file

Even slow internet (10 Mbps+) handles this fine.

### What if I get a new router or change ISPs?

**If you get a new router:**
1. Repeat Part 3 (port forwarding setup)
2. Everything else stays the same

**If you change ISPs:**
1. Check if new ISP has CG-NAT (repeat Part 3, Step 2)
2. Your public IP will change
3. Update printer IP in Bambuddy (Part 5, Step 9)
4. Redo port forwarding on new router

### Can I use a different cloud provider (AWS, Google Cloud)?

**Yes,** but:
- AWS and Google Cloud free tiers are time-limited (12 months)
- After 12 months, they charge $5-20/month
- Oracle Cloud is FREE FOREVER
- Setup process would be similar but slightly different

### Do I need to keep the SSH terminal open?

**No!** After setup:
- Close SSH terminal/PuTTY
- Close your computer
- Bambuddy keeps running on the server
- Only open SSH when you need to update or troubleshoot

### How do I update Bambuddy?

**Easy update process:**

```bash
cd ~/bambuddy
docker compose pull
docker compose up -d
```

This downloads the latest version and restarts Bambuddy.

### Can I use HTTPS instead of HTTP?

**Yes, but more advanced.** You would need:
- A domain name ($10-15/year)
- SSL certificate (free via Let's Encrypt)
- Reverse proxy setup (Nginx or Caddy)

This guide focuses on basic setup. HTTPS setup is beyond beginner scope.

### What if Oracle Cloud deletes my free tier?

**Oracle's free tier is permanent** as long as:
- You don't violate their terms of service
- You log in at least once every 90 days
- You don't upgrade to paid tier

**Backup plan:**
- Export your Bambuddy data regularly (it's stored in `~/bambuddy/data`)
- Can rebuild on new server in 1 hour using this guide

---

## 🔒 Security Best Practices

### 1. Use Strong Passwords

**For Bambuddy:**
- At least 12 characters
- Mix of letters, numbers, symbols
- Don't reuse passwords from other sites
- Use a password manager (Bitwarden, 1Password, LastPass)

**For Oracle Cloud:**
- Enable Two-Factor Authentication (2FA)
- In Oracle console: Profile icon → My Profile → Security

### 2. Limit Access by IP (Recommended)

Instead of allowing connections from anywhere (`0.0.0.0/0`), limit to your home:

**In Oracle Security List:**
- Change Source CIDR from `0.0.0.0/0` to `YOUR_HOME_IP/32`
- Example: `123.45.67.89/32`
- This only allows YOUR home to access the server

**Downside:** If your home IP changes, you'll need to update this rule.

### 3. Keep Your Server Updated

**Monthly maintenance:**
```bash
sudo apt update && sudo apt upgrade -y
sudo reboot
```

**What this does:** Installs security patches and bug fixes.

### 4. Monitor Access Logs

**Check who accessed Bambuddy:**
```bash
docker logs bambuddy | grep -i login
```

**Check server access:**
```bash
sudo last
```

Look for unfamiliar IPs or login attempts.

### 5. Backup Your Data

**Bambuddy stores data in:**
- `~/bambuddy/data` - database and settings
- `~/bambuddy/backups` - automatic backups

**Manual backup:**
```bash
cd ~
tar -czf bambuddy-backup-$(date +%Y%m%d).tar.gz bambuddy/
```

Download this file to your computer using SFTP or SCP.

### 6. Disable Root Login (Advanced)

**Edit SSH config:**
```bash
sudo nano /etc/ssh/sshd_config
```

Find and change:
```
PermitRootLogin yes
```
to:
```
PermitRootLogin no
```

Save and restart SSH:
```bash
sudo systemctl restart sshd
```

### 7. Set Up Fail2Ban (Advanced)

**Blocks IP addresses after multiple failed login attempts:**
```bash
sudo apt install fail2ban -y
sudo systemctl enable fail2ban
sudo systemctl start fail2ban
```

---

## 🚀 Advanced Features

### Feature 1: Automatic Timelapse Storage

Save timelapses from your prints automatically!

**Edit your docker-compose.yml:**
```bash
cd ~/bambuddy
nano docker-compose.yml
```

**Add a new volume line:**
```yaml
volumes:
  - ./data:/app/data
  - ./backups:/app/backups
  - ./timelapses:/app/timelapses  # Add this line
```

**Restart Bambuddy:**
```bash
docker compose down
docker compose up -d
```

**Timelapses will now be stored in `~/bambuddy/timelapses`**

### Feature 2: Custom Domain Name (Instead of IP:8000)

**Requirements:**
- A domain name (e.g., `myprinter.com`)
- Basic understanding of DNS

**Steps:**
1. Point domain's A record to your server IP
2. Install Nginx reverse proxy
3. Set up SSL with Let's Encrypt
4. Access via: `https://myprinter.com`

*Full guide beyond scope of this tutorial - search for "Nginx reverse proxy setup"*

### Feature 3: Email Notifications

Get emails when prints complete!

*This feature depends on Bambuddy version - check their documentation for latest features*

### Feature 4: Multiple User Accounts

**In Bambuddy settings:**
- Add additional user accounts
- Set permissions (view-only vs full control)
- Share access with family members

### Feature 5: API Access

**For developers:** Bambuddy may expose an API for custom integrations.

Check documentation at: https://github.com/Maziggy/Bambuddy

---

## 🤝 Contributing

Found an error in this guide? Want to add more details?

**How to contribute:**
1. Fork this repository
2. Make your changes
3. Submit a pull request

**Or simply:**
- Open an issue on GitHub
- Describe the problem or suggestion

**Contributors welcome!** Every improvement helps the community.

---

## 📜 License

This guide is released under the MIT License.

**You are free to:**
- ✅ Use this guide personally or commercially
- ✅ Modify and redistribute
- ✅ Share with friends and communities

**Attribution appreciated but not required!**

---

## 🙏 Acknowledgments

- **Bambuddy Developer:** [Maziggy](https://github.com/Maziggy/Bambuddy) - for creating this amazing tool
- **Oracle Cloud:** For providing permanent free tier
- **Bambu Lab Community:** For sharing knowledge and troubleshooting tips
- **You:** For taking the time to set this up and improve your 3D printing workflow!

---

## 📞 Support & Contact

**Need help?**
- 📧 Open an issue on GitHub
- 💬 Join r/BambuLab on Reddit
- 🌐 Bambuddy GitHub: https://github.com/Maziggy/Bambuddy
- 📚 Bambu Lab Wiki: https://wiki.bambulab.com

**Share your success!**
- Tag `#BambuLab` and `#Bambuddy` on social media
- Share this guide if it helped you
- Help other beginners in the community

---

## ⚖️ Disclaimer

**This guide is provided as-is:**
- ✅ Follow at your own risk
- ✅ Not affiliated with Bambu Lab or Oracle
- ✅ No warranty or guarantee of results
- ✅ Always backup your data
- ✅ Understand what you're doing before executing commands

**Security notice:**
- Opening ports to the internet has inherent risks
- Use strong passwords
- Keep software updated
- Monitor for unusual activity

**Bambu Lab notice:**
- This may void warranty (check with Bambu Lab)
- Uses printer in ways not officially supported
- Proceed only if you accept the risks

---

## 📊 Quick Reference Card

**Save this for later!**

### Essential IPs & Ports

| Item | Value | Notes |
|------|-------|-------|
| Oracle Server IP | `_______________` | Your cloud server |
| Home Public IP | `_______________` | Check: whatismyip.com |
| Printer Local IP | `192.168.0.97` | Or your chosen static IP |
| Printer MAC | `_______________` | From printer settings |
| Printer Access Code | `_______________` | 8 characters |
| Printer Serial | `_______________` | Starts with 01P |

### Ports

| Port | Purpose | Protocol |
|------|---------|----------|
| 8000 | Bambuddy Web UI | TCP |
| 8883 | Printer MQTT | TCP |
| 2021 | Camera Stream | TCP/UDP |
| 990 | FTP Transfer | TCP |

### Common Commands

**Access server:**
```bash
ssh -i /path/to/key.key ubuntu@YOUR_SERVER_IP
```

**Check Bambuddy status:**
```bash
docker ps
```

**View Bambuddy logs:**
```bash
docker logs bambuddy
```

**Restart Bambuddy:**
```bash
cd ~/bambuddy
docker compose restart
```

**Update Bambuddy:**
```bash
cd ~/bambuddy
docker compose pull
docker compose up -d
```

**Update server:**
```bash
sudo apt update && sudo apt upgrade -y
```

### Access URLs

- **Bambuddy:** `http://YOUR_SERVER_IP:8000`
- **Oracle Console:** https://cloud.oracle.com
- **Check Home IP:** https://whatismyip.com

---

## 📝 Changelog

**Version 1.0.0** (January 2026)
- Initial release
- Complete beginner-friendly guide
- Covers all Bambu Lab printer models
- Oracle Cloud Ampere A1 setup
- Troubleshooting section
- FAQ section

---

## 🎉 Success Stories

**We'd love to hear your success story!**

Once you get this working, consider:
- Sharing a screenshot of your setup
- Writing a review or testimonial
- Helping other beginners in forums
- Contributing improvements to this guide

**Together we make 3D printing more accessible for everyone!** 🚀

---

## 🔮 Future Updates

**Planned additions to this guide:**
- Video walkthrough
- More router-specific instructions
- HTTPS setup tutorial
- Multiple printer configurations
- Home Assistant integration
- Grafana monitoring dashboard
- Automatic filament tracking

**Stay tuned for updates!**

---

**Made with ❤️ for the 3D printing community**

*Last updated: January 30, 2026*

*Star this repo if it helped you! ⭐*
