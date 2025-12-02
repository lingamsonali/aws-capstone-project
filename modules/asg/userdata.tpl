#!/bin/bash
exec > /var/log/user-data.log 2>&1
set -xe

# Variables provided by Terraform
EFS_DNS="${efs_dns_name}"
TOMCAT_VERSION="9.0.88"

# 1. Update OS
dnf update -y

# 2. Install Java 17 & NFS utils
dnf install -y java-17-amazon-corretto
dnf install -y nfs-utils

# 3. Create mount point
mkdir -p /mnt/efs

# 4. Mount EFS
mount -t nfs4 -o nfsvers=4.1 $EFS_DNS:/ /mnt/efs

# Persist in fstab
echo "${efs_dns_name}:/ /mnt/efs nfs4 defaults,_netdev 0 0" >> /etc/fstab

# 5. Install Tomcat
cd /opt
wget https://dlcdn.apache.org/tomcat/tomcat-9/v${TOMCAT_VERSION}/bin/apache-tomcat-${TOMCAT_VERSION}.tar.gz
tar -xvf apache-tomcat-${TOMCAT_VERSION}.tar.gz
mv apache-tomcat-${TOMCAT_VERSION} tomcat
chmod +x /opt/tomcat/bin/*.sh

# 6. Create systemd service
cat <<EOF > /etc/systemd/system/tomcat.service
[Unit]
Description=Apache Tomcat Web Application Container
After=network.target

[Service]
Type=forking
User=root
Group=root
ExecStart=/opt/tomcat/bin/startup.sh
ExecStop=/opt/tomcat/bin/shutdown.sh
Restart=always

[Install]
WantedBy=multi-user.target
EOF

# 7. Start Tomcat
systemctl daemon-reload
systemctl enable tomcat
systemctl start tomcat

echo "Setup complete"
