#!/bin/bash
# NFS Server Setup Script
SHARED_DIR="/mnt/shared_folder"
CLIENT_IP="172.20.10.4"

echo "Configuring NFS Server..."
sudo apt-get update && sudo apt-get install -y nfs-kernel-server
sudo mkdir -p $SHARED_DIR
sudo chown nobody:nogroup $SHARED_DIR
sudo chmod 777 $SHARED_DIR

EXPORT_LINE="$SHARED_DIR $CLIENT_IP(rw,sync,no_subtree_check)"
if ! grep -q "$EXPORT_LINE" /etc/exports; then
    echo "$EXPORT_LINE" | sudo tee -a /etc/exports
fi

sudo exportfs -ra
sudo systemctl restart nfs-kernel-server
echo "NFS Server setup complete!"
