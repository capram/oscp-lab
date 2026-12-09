#!/usr/bin/env bash
set -euo pipefail

TOOLS_DIR="${HOME}/tools"

if [[ $EUID -eq 0 ]]; then
    echo "[!] Run as a regular user with sudo access, not as root." >&2
    exit 1
fi

echo "[*] Updating Kali..."
sudo apt-get update
# sudo DEBIAN_FRONTEND=noninteractive apt-get -y full-upgrade

echo "[*] Adding Sublime Text apt repository..."
sudo apt-get install -y curl gpg apt-transport-https
sudo install -d -m 0755 /etc/apt/keyrings
curl -fsSL https://download.sublimetext.com/sublimehq-pub.gpg \
    | sudo tee /etc/apt/keyrings/sublimehq-pub.asc >/dev/null
echo "deb [signed-by=/etc/apt/keyrings/sublimehq-pub.asc] https://download.sublimetext.com/ apt/stable/" \
    | sudo tee /etc/apt/sources.list.d/sublime-text.list >/dev/null
sudo apt-get update

echo "[*] Installing tools and AutoRecon dependencies..."
sudo apt-get install -y \
    terminator \
    sublime-text \
    pipx \
    python3-venv \
    git \
    seclists \
    curl \
    enum4linux \
    feroxbuster \
    gobuster \
    impacket-scripts \
    nbtscan \
    nikto \
    nmap \
    onesixtyone \
    oscanner \
    redis-tools \
    smbclient \
    smbmap \
    snmp \
    sslscan \
    sipvicious \
    tnscmd10g \
    whatweb \
    wkhtmltopdf \
    rlwrap \
    bloodhound \
    evil-winrm \
    netexec \
    hashcat \
    tmux \
    jq

echo "[*] Creating ${TOOLS_DIR} (flat, no subfolders)..."
mkdir -p "${TOOLS_DIR}"

echo "[*] Installing AutoRecon with pipx..."
pipx ensurepath
export PATH="${HOME}/.local/bin:${PATH}"
pipx install --force git+https://github.com/Tib3rius/AutoRecon.git

echo "[*] Downloading standalone scripts into ${TOOLS_DIR}..."
fetch() {  # fetch <filename> <url>
    curl -fsSL "$2" -o "${TOOLS_DIR}/$1"
}
PEASS="https://github.com/peass-ng/PEASS-ng/releases/latest/download"
fetch linpeas.sh      "${PEASS}/linpeas.sh"
fetch winPEASx64.exe  "${PEASS}/winPEASx64.exe"
fetch winPEASx86.exe  "${PEASS}/winPEASx86.exe"
fetch LinEnum.sh      "https://raw.githubusercontent.com/rebootuser/LinEnum/master/LinEnum.sh"
chmod +x "${TOOLS_DIR}"/*.sh

echo "[*] Symlinking executables into ${TOOLS_DIR}..."
ln -sf "${HOME}/.local/bin/autorecon" "${TOOLS_DIR}/autorecon"
ln -sf "$(command -v terminator)"     "${TOOLS_DIR}/terminator"
ln -sf "$(command -v subl)"           "${TOOLS_DIR}/subl"

echo "[*] Creating working directories..."
mkdir -p ~/labs ~/loot ~/wordlists

echo "[*] Configuring tmux..."
if [[ ! -f ~/.tmux.conf ]]; then
    cat > ~/.tmux.conf <<'EOF'
set -g mouse on
setw -g mode-keys vi
EOF
else
    echo "    ~/.tmux.conf exists, leaving it unchanged."
fi

echo "[*] Symlinking SecLists..."
ln -sfn /usr/share/seclists ~/wordlists/seclists

echo "[+] Bootstrap complete."
echo "[+] Open a new shell (or run: source ~/.bashrc) so pipx's PATH change takes effect."
