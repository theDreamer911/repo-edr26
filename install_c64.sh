#!/bin/bash

# --- KONFIGURASI ---
# Pastikan URL mengarah ke versi RPM yang sesuai untuk CentOS
S1_URL="https://github.com/theDreamer911/centos-64/raw/refs/heads/main/SentinelAgent_linux_x86_64_v25_4_2_21.rpm"
S1_TOKEN="eyJ1cmwiOiAiaHR0cHM6Ly9hcHNlMS0yMDAyLnNlbnRpbmVsb25lLm5ldCIsICJzaXRlX2tleSI6ICI4ZTM1MzUzNDA2MzVjYWJiMjNlNTljOWNhZmNhNWY1ZWMzZDEyNGJkYjU2YTFiMmEzNWUzMzdkYmU1NjY2OTA0In0="
INSTALLER_FILE="SentinelAgent_linux_x86_64_v25_4_2_21.rpm"

# --- PROSES INSTALASI ---
echo "==============================================="
echo "   SENTINELONE INSTALLATION AGENT (CENTOS)"
echo "==============================================="

# Cek apakah user menjalankan sebagai root/sudo
if [ "$EUID" -ne 0 ]; then 
  echo "[ERROR] Harap jalankan script ini dengan sudo atau sebagai root."
  exit 1
fi

echo -n "1. Memulai download... "
curl -L -# -o "$INSTALLER_FILE" "$S1_URL"

if [ $? -eq 0 ]; then
    echo "   [OK] Download selesai."
else
    echo "   [ERROR] Download gagal!"
    exit 1
fi

echo "2. Menginstal paket .rpm..."
# Menggunakan yum/dnf lebih baik daripada 'rpm -i' karena menangani dependensi otomatis
yum localinstall -y "$INSTALLER_FILE" > /dev/null 2>&1

if [ $? -eq 0 ]; then
    echo "   [OK] Instalasi berhasil."
else
    echo "   [ERROR] Instalasi gagal!"
    exit 1
fi

echo "3. Konfigurasi Site Token..."
/opt/sentinelone/bin/sentinelctl management token set "$S1_TOKEN"

echo "4. Menjalankan Agent..."
/opt/sentinelone/bin/sentinelctl control start

echo "5. Membersihkan file installer..."
rm -f "$INSTALLER_FILE"

echo "==============================================="
echo "INSTALASI SELESAI!"
echo "Status Agent Saat Ini:"
/opt/sentinelone/bin/sentinelctl control status
echo "==============================================="