#!/bin/bash

# --- KONFIGURASI ---
S1_URL="https://github.com/theDreamer911/edr-ubuntu64/raw/refs/heads/main/SentinelAgent-aarch64_linux_aarch64_v25_4_2_21.deb"
S1_TOKEN="eyJ1cmwiOiAiaHR0cHM6Ly9hcHNlMS0yMDAyLnNlbnRpbmVsb25lLm5ldCIsICJzaXRlX2tleSI6ICI4ZTM1MzUzNDA2MzVjYWJiMjNlNTljOWNhZmNhNWY1ZWMzZDEyNGJkYjU2YTFiMmEzNWUzMzdkYmU1NjY2OTA0In0="
# Tambahkan GITHUB_TOKEN di bawah jika repo private
# GITHUB_TOKEN="ghp_xxxx" 

# --- PROSES INSTALASI ---
echo "==============================================="
echo "   SENTINELONE INSTALLATION AGENT"
echo "==============================================="

echo -n "1. Memulai download... "
# Gunakan -# untuk progress bar garis (#), --show-error agar tetap tahu jika gagal
# Jika private, tambahkan: -H "Authorization: token $GITHUB_TOKEN"
curl -L -# -o s1-agent.deb "$S1_URL"

if [ $? -eq 0 ]; then
    echo "   [OK] Download selesai."
else
    echo "   [ERROR] Download gagal!"
    exit 1
fi

echo "2. Menginstal paket .deb (mohon tunggu)..."
sudo dpkg -i s1-agent.deb > /dev/null 2>&1

echo "3. Konfigurasi Site Token..."
sudo /opt/sentinelone/bin/sentinelctl management token set "$S1_TOKEN"

echo "4. Menjalankan Agent..."
sudo /opt/sentinelone/bin/sentinelctl control start

echo "5. Membersihkan file installer..."
rm s1-agent.deb

echo "==============================================="
echo "INSTALASI SELESAI!"
echo "Status Agent Saat Ini:"
sudo /opt/sentinelone/bin/sentinelctl control status
echo "==============================================="
