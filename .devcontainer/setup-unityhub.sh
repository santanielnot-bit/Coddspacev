#!/usr/bin/env bash
# Dipanggil otomatis oleh devcontainer.json saat Codespace dibuat.
# Memasang Unity Hub (Linux) dan Firefox di desktop virtual.
set -euo pipefail

sudo apt-get update
sudo apt-get install -y wget gpg ca-certificates firefox-esr xdg-utils

# Repo resmi Unity Hub untuk Debian/Ubuntu
wget -qO - https://hub.unity3d.com/linux/keys/public | gpg --dearmor | sudo tee /usr/share/keyrings/Unity_Technologies_ApS.gpg > /dev/null
echo "deb [signed-by=/usr/share/keyrings/Unity_Technologies_ApS.gpg] https://hub.unity3d.com/linux/repos/deb stable main" | sudo tee /etc/apt/sources.list.d/unityhub.list > /dev/null
sudo apt-get update
sudo apt-get install -y unityhub

# Browser bawaan = Firefox, dan link unityhub:// dibuka oleh Unity Hub
xdg-settings set default-web-browser firefox-esr.desktop || true
xdg-mime default unityhub.desktop x-scheme-handler/unityhub || true

# Skrip peluncur: jalankan Hub tanpa sandbox/GPU (wajib di container)
cat > "$HOME/start-hub.sh" <<'EOS'
#!/usr/bin/env bash
export DISPLAY=${DISPLAY:-:1}
unityhub --no-sandbox --disable-gpu --disable-software-rasterizer
EOS
chmod +x "$HOME/start-hub.sh"

echo "Selesai. Buka desktop di port 6080, lalu jalankan: ~/start-hub.sh"
