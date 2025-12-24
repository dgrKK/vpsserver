#!/bin/bash

# 1. Update and Upgrade System
sudo apt update && sudo apt upgrade -y

# 2. Install Xfce4 Desktop Environment (Lightweight for VPS)
sudo apt install xfce4 xfce4-goodies -y

# 3. Install TightVNC Server and DBus requirements
sudo apt install tightvncserver dbus-x11 -y

# 4. Install Google Chrome (Browser)
wget https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
sudo apt install ./google-chrome-stable_current_amd64.deb -y
rm google-chrome-stable_current_amd64.deb

# 5. Initial VNC Setup to create config files
# Note: This will prompt you for a password manually in the next step
echo "--- PREPARING VNC CONFIGURATION ---"
vncserver
vncserver -kill :1

# 6. Create the xstartup file to launch Xfce
cat <<EOT > ~/.vnc/xstartup
#!/bin/sh
unset SESSION_MANAGER
unset DBUS_SESSION_BUS_ADDRESS
startxfce4 &
EOT

chmod +x ~/.vnc/xstartup

# 7. Start VNC Server on Display :1
vncserver :1 -geometry 1280x800 -depth 24

echo "----------------------------------------------------------------"
echo "SETUP COMPLETE!"
echo "You can now connect via VNC to: YOUR_SERVER_IP:5901"
echo "----------------------------------------------------------------"
