#!/bin/bash

SERVER_IP="172.20.10.2"
MOUNT_POINT="/mnt/shared_from_server"

echo "--- Starting NFS Client Setup ---"

# 1. התקנת הכלים
sudo apt-get update
sudo apt-get install -y nfs-common

# 2. יצירת תיקיית החיבור
sudo mkdir -p $MOUNT_POINT

# 3. חיבור התיקייה (Mount)
sudo mount $SERVER_IP:/mnt/shared_folder $MOUNT_POINT

# 4. הוספה ל-fstab כדי שזה יקרה אוטומטית בהדלקה הבאה
FSTAB_LINE="$SERVER_IP:/mnt/shared_folder $MOUNT_POINT nfs defaults 0 0"
if ! grep -q "$FSTAB_LINE" /etc/fstab; then
    echo "$FSTAB_LINE" | sudo tee -a /etc/fstab
fi

echo "--- Client is connected to Server! ---"
