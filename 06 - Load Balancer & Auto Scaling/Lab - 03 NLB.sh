#!/bin/bash

yum update -y
yum install httpd -y

systemctl start httpd
systemctl enable httpd

SERVER_NAME=$(hostname)

echo "Welcome To $SERVER_NAME" > /var/www/html/index.html