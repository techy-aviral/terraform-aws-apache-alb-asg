#!/bin/bash
sudo apt update -y
sudo apt install apache2 -y
sudo systemctl enable --now apache2
sudo su -l
PRIVATE_IP=$(curl -s http://169.254.169.254/latest/meta-data/local-ipv4)
echo "<h1>Served by instance: $PRIVATE_IP</h1>" > /var/www/html/index.html