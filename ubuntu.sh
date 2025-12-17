#!/data/data/com.termux/files/usr/bin/bash

G="\033[1;32m"
DG="\033[0;32m"
W="\033[1;37m"
R="\033[0m"

clear

echo -e "${G}"
echo " ██████╗ ██████╗  ██████╗  ██████╗ ████████╗"
echo " ██╔══██╗██╔══██╗██╔═══██╗██╔═══██╗╚══██╔══╝"
echo " ██████╔╝██████╔╝██║   ██║██║   ██║   ██║   "
echo " ██╔═══╝ ██╔══██╗██║   ██║██║   ██║   ██║   "
echo " ██║     ██║  ██║╚██████╔╝╚██████╔╝   ██║   "
echo " ╚═╝     ╚═╝  ╚═╝ ╚═════╝  ╚═════╝    ╚═╝   "
echo -e "${W}        UBUNTU PROOT INSTALLER"
echo -e "${DG}              By ILHM${R}"
echo
sleep 2

echo -e "${G}[+] Updating Termux system...${R}"
pkg update -y && pkg upgrade -y || exit 1
echo -e "${DG}[✓] Done\n${R}"
sleep 1

echo -e "${G}[+] Installing dependencies...${R}"
pkg install wget proot-distro git tar -y || exit 1
echo -e "${DG}[✓] Dependencies installed\n${R}"
sleep 1

echo -e "${G}[+] Installing Ubuntu PRoot...${R}"
proot-distro install ubuntu || exit 1
echo -e "${DG}[✓] Ubuntu installed\n${R}"
sleep 1

echo -e "${G}[+] Initializing Ubuntu environment...${R}"
proot-distro login ubuntu << 'EOF'
G="\033[1;32m"
DG="\033[0;32m"
W="\033[1;37m"
R="\033[0m"

clear
echo -e "${G}"
echo " ========================================="
echo "   UBUNTU PROOT ENVIRONMENT INITIALIZED"
echo " ========================================="
echo -e "${DG}                By ILHM${R}"
echo

echo -e "${G}[+] Updating Ubuntu packages...${R}"
apt update -y && apt upgrade -y

echo -e "${G}[+] Installing base tools...${R}"
apt install sudo nano curl wget git -y

echo
echo -e "${DG}[✓] Ubuntu ready to use!${R}"
EOF

echo
echo -e "${G}==========================================${R}"
echo -e "${W} Ubuntu PRoot Successfully Installed${R}"
echo -e "${DG} Login anytime with:${R}"
echo -e "${G} proot-distro login ubuntu${R}"
echo -e "${DG} By ILHM${R}"
echo -e "${G}==========================================${R}"
