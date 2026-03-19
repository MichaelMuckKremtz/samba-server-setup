#!/bin/bash

# Raspberry Pi Samba Server Setup Script
# Shares /home/pi with read/write access for user pi

set -e

# Must run as root
if [ "$EUID" -ne 0 ]; then
  echo "Please run with sudo: sudo ./setup_samba.sh"
  exit 1
fi

echo "=== Raspberry Pi Samba Server Setup ==="

# Update package list and install Samba
echo "[1/5] Updating package list..."
apt-get update -y

echo "[2/5] Installing Samba..."
apt-get install -y samba samba-common-bin

echo "[3/5] Configuring Samba..."

# Comment out the default [pi] share block in smb.conf
# Matches from [pi] line up to the next [section] header or end of file
sed -i '/^\[pi\]/,/^\[/ s/^\([^#[]\)/#\1/' /etc/samba/smb.conf

# Remove any trailing comment lines from the [pi] block (cleanup)
# We rely on the sed above leaving the section intact but commented

# Append new [pihome] share if not already present
if ! grep -q '^\[pihome\]' /etc/samba/smb.conf; then
  cat >> /etc/samba/smb.conf << 'EOF'

[pihome]
   comment= Pi Home
   path=/home/pi
   browseable=Yes
   writeable=Yes
   only guest=no
   create mask=0644
   directory mask=0755
   public=no
   valid users=pi
EOF
  echo "  Share [pihome] added."
else
  echo "  Share [pihome] already exists, skipping."
fi

echo "[4/5] Restarting Samba services..."
systemctl restart smbd
systemctl restart nmbd

echo "[5/5] Set a Samba password for user 'pi':"
smbpasswd -a pi

echo ""
echo "=== Setup complete! ==="
echo "You can now access your share from another device on the network."
echo ""
echo "  Windows:  \\\\$(hostname -I | awk '{print $1}')\\pihome"
echo "  Mac/Linux: smb://$(hostname -I | awk '{print $1}')/pihome"
