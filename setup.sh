#!/bin/bash

#########################################################################
# Bambu Lab Cloud Bridge - Automated Setup Script
# 
# This script automates the server setup process for advanced users.
# 
# WARNING: Only use this if you understand what each command does!
# Beginners should follow the complete guide step-by-step.
#
# Usage: 
#   wget https://raw.githubusercontent.com/reachkamrul/bambu-lab-cloud-bridge/main/setup.sh
#   chmod +x setup.sh
#   ./setup.sh
#
# OR:
#   curl -fsSL https://raw.githubusercontent.com/reachkamrul/bambu-lab-cloud-bridge/main/setup.sh | bash
#########################################################################

set -e  # Exit on error

# Color codes for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Print functions
print_info() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Banner
echo -e "${GREEN}"
cat << "EOF"
╔═══════════════════════════════════════════════════════════════╗
║                                                               ║
║   ██████╗  █████╗ ███╗   ███╗██████╗ ██╗   ██╗               ║
║   ██╔══██╗██╔══██╗████╗ ████║██╔══██╗██║   ██║               ║
║   ██████╔╝███████║██╔████╔██║██████╔╝██║   ██║               ║
║   ██╔══██╗██╔══██║██║╚██╔╝██║██╔══██╗██║   ██║               ║
║   ██████╔╝██║  ██║██║ ╚═╝ ██║██████╔╝╚██████╔╝               ║
║   ╚═════╝ ╚═╝  ╚═╝╚═╝     ╚═╝╚═════╝  ╚═════╝                ║
║                                                               ║
║            Lab Cloud Bridge - Automated Setup                ║
║                                                               ║
╚═══════════════════════════════════════════════════════════════╝
EOF
echo -e "${NC}"

print_info "Starting automated setup for Bambu Lab Cloud Bridge..."
echo ""

# Check if running as root
if [ "$EUID" -eq 0 ]; then 
    print_error "Please do not run this script as root!"
    print_info "Run as a regular user with sudo privileges."
    exit 1
fi

# Check if running on Ubuntu
if [ ! -f /etc/lsb-release ]; then
    print_error "This script is designed for Ubuntu!"
    print_warning "It may work on other Debian-based systems, but is untested."
    read -p "Continue anyway? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
fi

# Get timezone
print_info "Detecting your timezone..."
TIMEZONE=$(timedatectl show -p Timezone --value)
print_success "Detected timezone: $TIMEZONE"
read -p "Is this correct? (Y/n): " -n 1 -r
echo
if [[ $REPLY =~ ^[Nn]$ ]]; then
    print_info "Available timezones: https://en.wikipedia.org/wiki/List_of_tz_database_time_zones"
    read -p "Enter your timezone (e.g., America/New_York): " TIMEZONE
fi

# Update system
print_info "Step 1/6: Updating system packages..."
sudo apt update -qq
sudo apt upgrade -y -qq
print_success "System updated!"
echo ""

# Install Docker
print_info "Step 2/6: Installing Docker..."
if command -v docker &> /dev/null; then
    print_warning "Docker is already installed. Skipping..."
else
    curl -fsSL https://get.docker.com -o /tmp/get-docker.sh
    sudo sh /tmp/get-docker.sh > /dev/null 2>&1
    sudo usermod -aG docker $USER
    rm /tmp/get-docker.sh
    print_success "Docker installed successfully!"
fi
echo ""

# Configure firewall
print_info "Step 3/6: Configuring iptables firewall..."
print_info "Opening ports: 8000, 8883, 2021, 990..."

sudo iptables -I INPUT 1 -p tcp --dport 8883 -j ACCEPT
sudo iptables -I INPUT 1 -p tcp --dport 2021 -j ACCEPT
sudo iptables -I INPUT 1 -p udp --dport 2021 -j ACCEPT
sudo iptables -I INPUT 1 -p tcp --dport 990 -j ACCEPT
sudo iptables -I INPUT 1 -p tcp --dport 8000 -j ACCEPT

# Make firewall rules persistent
if ! command -v netfilter-persistent &> /dev/null; then
    print_info "Installing iptables-persistent..."
    echo iptables-persistent iptables-persistent/autosave_v4 boolean true | sudo debconf-set-selections
    echo iptables-persistent iptables-persistent/autosave_v6 boolean true | sudo debconf-set-selections
    sudo apt install -y iptables-persistent -qq
fi

sudo netfilter-persistent save > /dev/null 2>&1
print_success "Firewall configured!"
echo ""

# Create Bambuddy directory
print_info "Step 4/6: Creating Bambuddy directory..."
mkdir -p ~/bambuddy
cd ~/bambuddy
print_success "Directory created at ~/bambuddy"
echo ""

# Create docker-compose.yml
print_info "Step 5/6: Creating docker-compose.yml..."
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
      - ./timelapses:/app/timelapses
    environment:
      - TZ=${TIMEZONE}
    healthcheck:
      test: ["CMD", "curl", "-f", "http://localhost:8000"]
      interval: 30s
      timeout: 10s
      retries: 3
EOF
print_success "docker-compose.yml created!"
echo ""

# Start Bambuddy
print_info "Step 6/6: Starting Bambuddy..."
print_info "This may take a few minutes on first run (downloading Docker image)..."

# Need to start a new shell for docker group to take effect
if ! groups | grep -q docker; then
    print_warning "Docker group not active in current session."
    print_warning "You may need to log out and back in, or run:"
    print_info "  newgrp docker"
    print_info "  docker compose up -d"
else
    docker compose up -d
    print_success "Bambuddy is starting!"
fi

echo ""
echo ""
print_success "═══════════════════════════════════════════════════════"
print_success "   SETUP COMPLETE! 🎉"
print_success "═══════════════════════════════════════════════════════"
echo ""

# Get server IP
SERVER_IP=$(curl -s ifconfig.me 2>/dev/null || curl -s icanhazip.com 2>/dev/null || echo "YOUR_SERVER_IP")

print_info "Next steps:"
echo ""
echo "1. Wait 30 seconds for Bambuddy to fully start"
echo ""
echo "2. Open your web browser and go to:"
echo -e "   ${GREEN}http://${SERVER_IP}:8000${NC}"
echo ""
echo "3. Create your admin account"
echo ""
echo "4. Configure your router port forwarding:"
echo "   - Port 8883 (TCP) → Your printer IP"
echo "   - Port 2021 (TCP/UDP) → Your printer IP"
echo "   - Port 990 (TCP) → Your printer IP"
echo ""
echo "5. Enable Developer Mode on your printer:"
echo "   Settings → Network → Developer Mode → ON"
echo ""
echo "6. Add your printer in Bambuddy using:"
echo "   - Your home public IP (check: https://whatismyip.com)"
echo "   - Printer access code (from printer settings)"
echo "   - Printer serial number"
echo ""
echo -e "${YELLOW}📚 For detailed instructions, see the complete guide:${NC}"
echo "   https://github.com/reachkamrul/bambu-lab-cloud-bridge"
echo ""

# Check if Bambuddy is running
sleep 5
if docker ps | grep -q bambuddy; then
    print_success "✅ Bambuddy is running!"
    echo ""
    echo "Check status with: docker ps"
    echo "View logs with: docker logs bambuddy"
else
    print_warning "⚠️  Bambuddy may not be running yet."
    echo ""
    echo "Run these commands to start it:"
    echo "  cd ~/bambuddy"
    echo "  newgrp docker"
    echo "  docker compose up -d"
fi

echo ""
print_info "═══════════════════════════════════════════════════════"
echo ""

# Create helper script
print_info "Creating helper commands..."
cat > ~/bambuddy/bambuddy-helper.sh <<'HELPER'
#!/bin/bash

case "$1" in
    start)
        cd ~/bambuddy && docker compose up -d
        echo "Bambuddy started!"
        ;;
    stop)
        cd ~/bambuddy && docker compose down
        echo "Bambuddy stopped!"
        ;;
    restart)
        cd ~/bambuddy && docker compose restart
        echo "Bambuddy restarted!"
        ;;
    logs)
        docker logs -f bambuddy
        ;;
    status)
        docker ps | grep bambuddy
        ;;
    update)
        cd ~/bambuddy && docker compose pull && docker compose up -d
        echo "Bambuddy updated!"
        ;;
    *)
        echo "Bambuddy Helper Commands:"
        echo "  ./bambuddy-helper.sh start    - Start Bambuddy"
        echo "  ./bambuddy-helper.sh stop     - Stop Bambuddy"
        echo "  ./bambuddy-helper.sh restart  - Restart Bambuddy"
        echo "  ./bambuddy-helper.sh logs     - View live logs"
        echo "  ./bambuddy-helper.sh status   - Check if running"
        echo "  ./bambuddy-helper.sh update   - Update to latest version"
        ;;
esac
HELPER

chmod +x ~/bambuddy/bambuddy-helper.sh
print_success "Helper script created at ~/bambuddy/bambuddy-helper.sh"
echo ""
echo "Quick commands:"
echo "  ~/bambuddy/bambuddy-helper.sh start"
echo "  ~/bambuddy/bambuddy-helper.sh logs"
echo "  ~/bambuddy/bambuddy-helper.sh update"
echo ""

print_success "All done! Happy printing! 🖨️✨"
