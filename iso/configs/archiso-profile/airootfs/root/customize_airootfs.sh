#!/usr/bin/env bash
set -euo pipefail

# Install Orbit OS Calamares config (avoids pacstrap file conflicts with cachyos-calamares)
if [ -d /etc/orbit-calamares ]; then
    rm -rf /etc/calamares
    mv /etc/orbit-calamares /etc/calamares
fi

# Create unprivileged live desktop user for SDDM + COSMIC Desktop
if ! id -u orbit >/dev/null 2>&1; then
    useradd -m -G wheel,video,audio,input,render,storage -s /usr/bin/fish orbit
fi
passwd -d orbit

cp -a /etc/skel/. /home/orbit/
chown -R orbit:orbit /home/orbit

# Auto-launch Calamares on the live ISO COSMIC desktop only (not in /etc/skel)
mkdir -p /home/orbit/.config/autostart
cat > /home/orbit/.config/autostart/calamares.desktop <<'EOF'
[Desktop Entry]
Type=Application
Name=Install Orbit OS
Exec=/usr/local/bin/launch-calamares
X-GNOME-Autostart-enabled=true
EOF
chown -R orbit:orbit /home/orbit/.config/autostart
