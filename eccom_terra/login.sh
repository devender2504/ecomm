#!/bin/bash
set -eux

apt update -y
apt install nginx git -y

systemctl enable nginx
systemctl start nginx

rm -rf /var/www/html/*

git clone https://github.com/devender2504/ecomm.git /tmp/ecomm

cp -r /tmp/ecomm/* /var/www/html/

chown -R www-data:www-data /var/www/html

systemctl restart nginx
