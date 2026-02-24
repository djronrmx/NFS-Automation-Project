# NFS Automation Project
This project automates the creation of a Network File System (NFS) between two Ubuntu VMs using Bash scripts.

## Contents
* `nfs_setup.sh`: Run this on the **Server** to share the directory.
* `nfs_client_setup.sh`: Run this on the **Client** to mount the shared directory.

## Setup Instructions
1. Run the server script first.
2. Update the `SERVER_IP` in the client script.
3. Run the client script to establish the connection.
