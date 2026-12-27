#!/usr/bin/env bash
# Run on the Ubuntu VM from the repo root, after Splunk is installed: sudo bash scripts/setup/setup-ubuntu.sh
set -euo pipefail
[ -d /opt/splunk ] || { echo "Install Splunk first"; exit 1; }
apt-get update
apt-get install -y openssh-server nginx rsyslog
# Log every failed attempt instead of 'message repeated N times'
sed -i 's/^\$RepeatedMsgReduction on/$RepeatedMsgReduction off/' /etc/rsyslog.conf
systemctl enable --now ssh nginx rsyslog
systemctl restart rsyslog
id labuser >/dev/null 2>&1 || useradd -m -s /bin/bash labuser
echo "Set a password for labuser (lab only, do not reuse a real one):"
passwd labuser
usermod -aG adm splunk
cp -r splunk_app/linux_detection /opt/splunk/etc/apps/
chown -R splunk:splunk /opt/splunk/etc/apps/linux_detection
sudo -u splunk /opt/splunk/bin/splunk restart
