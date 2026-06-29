#!/bin/bash
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

echo "========== Updating System =========="
apt-get update -y
apt-get upgrade -y

echo "========== Installing Dependencies =========="
apt-get install -y \
    unzip \
    curl \
    wget \
    gnupg \
    ca-certificates \
    software-properties-common \
    openjdk-21-jdk \
    postgresql \
    postgresql-contrib

echo "========== Configuring Linux Kernel ========"

cat <<EOF >> /etc/sysctl.conf
vm.max_map_count=262144
fs.file-max=65536
EOF

sysctl -p

cat <<EOF >> /etc/security/limits.conf
sonar   soft    nofile 65536
sonar   hard    nofile 65536
sonar   soft    nproc 4096
sonar   hard    nproc 4096
EOF

echo "========== Starting PostgreSQL =========="

systemctl enable postgresql
systemctl start postgresql

echo "========== Creating SonarQube Database =========="

sudo -u postgres psql <<EOF
CREATE USER sonar WITH ENCRYPTED PASSWORD 'admin123';
CREATE DATABASE sonarqube OWNER sonar;
GRANT ALL PRIVILEGES ON DATABASE sonarqube TO sonar;
EOF

echo "========== Downloading SonarQube =========="

cd /tmp

SONAR_VERSION="26.4.0.121862"

curl -L \
https://binaries.sonarsource.com/Distribution/sonarqube/sonarqube-${SONAR_VERSION}.zip \
-o sonarqube.zip

unzip -q sonarqube.zip -d /opt

mv /opt/sonarqube-${SONAR_VERSION} /opt/sonarqube

echo "========== Creating Sonar User =========="

groupadd sonar || true

useradd \
-r \
-d /opt/sonarqube \
-s /bin/bash \
-g sonar \
sonar || true

chown -R sonar:sonar /opt/sonarqube

chmod -R 755 /opt/sonarqube

chmod 1777 /tmp

echo "========== Configuring SonarQube =========="

cat <<EOF > /opt/sonarqube/conf/sonar.properties

sonar.jdbc.username=sonar
sonar.jdbc.password=admin123
sonar.jdbc.url=jdbc:postgresql://localhost/sonarqube

sonar.web.host=0.0.0.0
sonar.web.port=9000

sonar.web.javaAdditionalOpts=-server -Xmx1024m
sonar.search.javaOpts=-Xms512m -Xmx512m

EOF

echo "========== Creating Systemd Service =========="

cat <<EOF > /etc/systemd/system/sonarqube.service

[Unit]
Description=SonarQube Service
After=network.target postgresql.service

[Service]
Type=forking

User=sonar
Group=sonar

ExecStart=/opt/sonarqube/bin/linux-x86-64/sonar.sh start
ExecStop=/opt/sonarqube/bin/linux-x86-64/sonar.sh stop

Restart=always
RestartSec=10

LimitNOFILE=65536
LimitNPROC=4096

[Install]
WantedBy=multi-user.target

EOF

systemctl daemon-reload

systemctl enable sonarqube

systemctl start sonarqube

echo "========== Installing Nginx =========="

apt-get install -y nginx

rm -f /etc/nginx/sites-enabled/default
rm -f /etc/nginx/sites-available/default

cat <<EOF > /etc/nginx/sites-available/sonarqube
server {

    listen 80 default_server;
    server_name _;

    access_log /var/log/nginx/sonarqube.access.log;
    error_log  /var/log/nginx/sonarqube.error.log;

    proxy_buffers 16 64k;
    proxy_buffer_size 128k;

    location / {

        proxy_pass http://127.0.0.1:9000;

        proxy_http_version 1.1;

        proxy_set_header Host \$host;
        proxy_set_header X-Real-IP \$remote_addr;
        proxy_set_header X-Forwarded-For \$proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto \$scheme;

        proxy_connect_timeout 60;
        proxy_send_timeout 60;
        proxy_read_timeout 60;
    }

}
EOF

ln -s /etc/nginx/sites-available/sonarqube /etc/nginx/sites-enabled/sonarqube

nginx -t

systemctl enable nginx

systemctl restart nginx

echo "========== Installation Complete =========="

java -version

systemctl status postgresql --no-pager

systemctl status sonarqube --no-pager

echo ""
echo "==============================================="
echo " SonarQube Installation Completed Successfully "
echo ""
echo " Access URL:"
echo " http://<EC2-PUBLIC-IP>:9000"
echo ""
echo " Default Credentials:"
echo " Username: admin"
echo " Password: admin"
echo "==============================================="