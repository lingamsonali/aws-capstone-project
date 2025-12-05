#!/bin/bash
set -xe

tomcat_version=${tomcat_version}
efs_dns=${efs_dns}       
s3_bucket=${s3_bucket}   
s3_key=${s3_key}         
app_war_name=${app_war_name} 


dnf update -y
dnf install -y java-17-amazon-corretto nfs-utils aws-cli


TOMCAT_DIR="/opt/tomcat"
mkdir -p $TOMCAT_DIR
# Create tomcat user if not exists
useradd -r -m -U -d $TOMCAT_DIR tomcat || true

cd /tmp
wget https://archive.apache.org/dist/tomcat/tomcat-9/v${tomcat_version}/bin/apache-tomcat-${tomcat_version}.tar.gz
tar -xzf apache-tomcat-${tomcat_version}.tar.gz

rm -rf $TOMCAT_DIR/*

mv apache-tomcat-${tomcat_version}/* $TOMCAT_DIR/
chown -R tomcat:tomcat $TOMCAT_DIR
chmod +x /opt/tomcat/bin/*.sh

chmod -R u+rwx $TOMCAT_DIR/work $TOMCAT_DIR/temp $TOMCAT_DIR/logs
chmod -R g+rx $TOMCAT_DIR/conf
chmod -R o-rwx $TOMCAT_DIR/conf



# ------------------------------
# MOUNT EFS
# ------------------------------
mkdir -p $TOMCAT_DIR/webapps
if mount -t nfs4 -o nfsvers=4.1 ${efs_dns}:/ $TOMCAT_DIR/webapps; then
    echo "${efs_dns}:/ $TOMCAT_DIR/webapps nfs4 defaults,_netdev,nfsvers=4.1 0 0" >> /etc/fstab
    echo "EFS successfully mounted."
else
    echo "WARNING: EFS Mount failed. Check security group and EFS availability."
fi
chown -R tomcat:tomcat /opt/tomcat/webapps
chmod -R 755 /opt/tomcat/webapps


echo "Creating and enabling Tomcat systemd service..."
cat <<EOF >/etc/systemd/system/tomcat.service
[Unit]
Description=Apache Tomcat Web Application Container
After=network.target

[Service]
Type=forking
User=tomcat
Group=tomcat

Environment=JAVA_HOME=/usr/lib/jvm/java-17-amazon-corretto
Environment=CATALINA_HOME=$TOMCAT_DIR
Environment=CATALINA_BASE=$TOMCAT_DIR

ExecStart=$TOMCAT_DIR/bin/startup.sh
ExecStop=$TOMCAT_DIR/bin/shutdown.sh  
# FIX CONFIRMED: Using shutdown.sh extension

Restart=always
RestartSec=10
LimitNOFILE=65535

[Install]
WantedBy=multi-user.target
EOF


systemctl daemon-reload
systemctl enable tomcat


# DOWNLOAD WAR FILE FROM S3
# ------------------------------
aws s3 cp s3://${s3_bucket}/${s3_key} $TOMCAT_DIR/webapps/${app_war_name}

chown tomcat:tomcat $TOMCAT_DIR/webapps/${app_war_name}

# ------------------------------
# START TOMCAT
# ------------------------------
systemctl start tomcat
