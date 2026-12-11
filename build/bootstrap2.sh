#!/usr/bin/env bash

set -euo pipefail

TOOLS="$HOME/tools"

echo "[+] Creating $TOOLS"
mkdir -p "$TOOLS"

cd "$TOOLS"

clone_repo () {
    REPO="$1"
    DIR="$2"

    if [ ! -d "$DIR" ]; then
        echo "[+] Cloning $DIR"
        git clone --depth 1 "$REPO" "$DIR"
    else
        echo "[*] $DIR already exists"
    fi
}

echo
echo "[+] OSCP Toolkit Installation"
echo

#################################################
# Core Enumeration
#################################################

clone_repo https://github.com/Tib3rius/AutoRecon.git autorecon

#################################################
# Wordlists
#################################################

clone_repo https://github.com/danielmiessler/SecLists.git SecLists

#################################################
# Linux Privesc
#################################################

clone_repo https://github.com/carlospolop/PEASS-ng.git PEASS-ng
clone_repo https://github.com/rebootuser/LinEnum.git LinEnum

#################################################
# References
#################################################

clone_repo https://github.com/swisskyrepo/PayloadsAllTheThings.git PayloadsAllTheThings

#################################################
# AD / Windows
#################################################

clone_repo https://github.com/Pennyw0rth/NetExec.git NetExec
clone_repo https://github.com/lgandx/Responder.git Responder
clone_repo https://github.com/fortra/impacket.git impacket

#################################################
# Web
#################################################

clone_repo https://github.com/ffuf/ffuf.git ffuf
clone_repo https://github.com/projectdiscovery/httpx.git httpx

#################################################
# Pivoting
#################################################

clone_repo https://github.com/nicocha30/ligolo-ng.git ligolo-ng
clone_repo https://github.com/jpillora/chisel.git chisel

#################################################
# Kerberos
#################################################

clone_repo https://github.com/ropnop/kerbrute.git kerbrute

#################################################
# pspy binaries
#################################################

echo "[+] Downloading pspy"

wget -q -O pspy32 \
https://github.com/DominicBreuker/pspy/releases/latest/download/pspy32

wget -q -O pspy64 \
https://github.com/DominicBreuker/pspy/releases/latest/download/pspy64

chmod +x pspy32 pspy64

#################################################
# AutoRecon virtual environment
#################################################

if command -v python3 >/dev/null 2>&1; then

    echo "[+] Configuring AutoRecon"

    if [ ! -d "autorecon/venv" ]; then
        python3 -m venv autorecon/venv
    fi

    source autorecon/venv/bin/activate

    python -m pip install --upgrade pip setuptools wheel

    cd autorecon

    pip install -r requirements.txt

    # Install AutoRecon itself into the venv
    pip install .

    cd ..

    deactivate

    echo "[+] AutoRecon installation complete"

fi

echo
echo "[+] Complete"
echo "[+] Tools installed in: $TOOLS"
echo
