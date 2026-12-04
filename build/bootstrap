#!/bin/bash

set -e

TOOLS="$HOME/tools"

echo "[+] Creating tool directories..."

mkdir -p $TOOLS/{linux,windows,ad,tunnels,wordlists}

########################################
# Linux
########################################

echo "[+] Downloading Linux tools..."

wget -q -O $TOOLS/linux/pspy64 \
https://github.com/DominicBreuker/pspy/releases/latest/download/pspy64

wget -q -O $TOOLS/linux/pspy32 \
https://github.com/DominicBreuker/pspy/releases/latest/download/pspy32

wget -q -O $TOOLS/linux/linpeas.sh \
https://github.com/carlospolop/PEASS-ng/releases/latest/download/linpeas.sh

chmod +x $TOOLS/linux/*

########################################
# Windows
########################################

echo "[+] Downloading Windows tools..."

wget -q -O $TOOLS/windows/winPEASx64.exe \
https://github.com/carlospolop/PEASS-ng/releases/latest/download/winPEASx64.exe

wget -q -O $TOOLS/windows/winPEASx86.exe \
https://github.com/carlospolop/PEASS-ng/releases/latest/download/winPEASx86.exe

wget -q -O $TOOLS/windows/Seatbelt.exe \
https://github.com/r3motecontrol/Ghostpack-CompiledBinaries/raw/master/Seatbelt.exe

########################################
# AD
########################################

echo "[+] Downloading AD tools..."

git clone https://github.com/BloodHoundAD/SharpHound.git \
$TOOLS/ad/SharpHound 2>/dev/null || true

########################################
# Tunneling
########################################

echo "[+] Downloading Chisel..."

LATEST=$(curl -s https://api.github.com/repos/jpillora/chisel/releases/latest \
| grep browser_download_url \
| grep linux_amd64.gz \
| cut -d '"' -f4)

wget -q -O /tmp/chisel.gz $LATEST

gunzip -c /tmp/chisel.gz > $TOOLS/tunnels/chisel

chmod +x $TOOLS/tunnels/chisel

########################################
# Wordlists
########################################

echo "[+] Linking SecLists..."

if [ -d /usr/share/seclists ]; then
    ln -sf /usr/share/seclists $TOOLS/wordlists/SecLists
fi

########################################
# Python Server Helper
########################################

cat > $TOOLS/serve.sh << 'EOF'
#!/bin/bash
python3 -m http.server 8000
EOF

chmod +x $TOOLS/serve.sh

echo ""
echo "[+] Complete"
echo "[+] Tools located in: $TOOLS"
