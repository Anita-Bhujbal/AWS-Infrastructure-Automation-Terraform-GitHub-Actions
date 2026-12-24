#!/bin/bash
set -euxo pipefail

dnf update -y
dnf install -y nginx

systemctl enable nginx
systemctl start nginx

cat > /usr/share/nginx/html/index.html <<'HTML'
<!DOCTYPE html>
<html>
<head>
    <title>Project 03 - Terraform Automation</title>
</head>
<body>
    <h1>Welcome to Project 03</h1>
    <h2>AWS Infrastructure Provisioned Using Terraform</h2>
    <p>This EC2 instance was deployed using Infrastructure as Code.</p>
    <p>Web server: Nginx</p>
</body>
</html>
HTML
