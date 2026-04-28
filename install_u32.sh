#!/bin/bash

# --- KONFIGURASI ---
S1_URL="https://github.com/theDreamer911/edr-ubuntu64/raw/refs/heads/main/SentinelAgent-aarch64_linux_aarch64_v25_4_2_21.deb"
S1_TOKEN="eyJ1cmwiOiAiaHR0cHM6Ly9hcHNlMS0yMDAyLnNlbnRpbmVsb25lLm5ldCIsICJzaXRlX2tleSI6ICI4ZTM1MzUzNDA2MzVjYWJiMjNlNTljOWNhZmNhNWY1ZWMzZDEyNGJkYjU2YTFiMmEzNWUzMzdkYmU1NjY2OTA0In0="
# Tambahkan GITHUB_TOKEN di bawah jika repo private
# GITHUB_TOKEN="ghp_xxxx" 

echo "==============================================="
echo "   SENTINELONE INSTALLATION AGENT"
echo "==============================================="

echo -n "1. Memulai download... "
# Kita download dengan nama file yang lebih sederhana saja
curl -L -# -o SentinelAgent-aarch64_linux_aarch64_v25_4_2_21.deb "$S1_URL"

if [ $? -eq 0 ]; then
    echo "   [OK] Download selesai."
else
    echo "   [ERROR] Download gagal!"
    exit 1
fi

echo "2. Menginstal paket .deb..."
# Hapus > /dev/null supaya kalau error kelihatan kenapa
sudo dpkg -i SentinelAgent-aarch64_linux_aarch64_v25_4_2_21.deb || {
    echo "   [!] Ada masalah dependency, mencoba memperbaiki..."
    sudo apt-get install -f -y
    sudo dpkg -i SentinelAgent-aarch64_linux_aarch64_v25_4_2_21.deb
}

# Cek apakah folder sentinelone benar-benar ada setelah install
if [ ! -f "/opt/sentinelone/bin/sentinelctl" ]; then
    echo "   [ERROR] File sentinelctl tidak ditemukan! Instalasi GAGAL."
    exit 1
fi

echo "3. Konfigurasi Site Token..."
sudo /opt/sentinelone/bin/sentinelctl management token set "$S1_TOKEN"

echo "4. Menjalankan Agent..."
sudo /opt/sentinelone/bin/sentinelctl control start

echo "5. Membersihkan file installer..."
rm SentinelAgent-aarch64_linux_aarch64_v25_4_2_21.deb

echo "==============================================="
echo "INSTALASI SELESAI!"
echo "Status Agent Saat Ini:"
sudo /opt/sentinelone/bin/sentinelctl control status
echo "==============================================="