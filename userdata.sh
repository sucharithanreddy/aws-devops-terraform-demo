#!/bin/bash
yum update -y
yum install -y nginx
systemctl enable nginx
systemctl start nginx

cat <<EOF > /usr/share/nginx/html/index.html
<html>
  <head>
    <title>AWS DevOps Terraform Demo</title>
  </head>
  <body>
    <h1>Welcome to AWS DevOps Terraform Demo</h1>
    <p>Provisioned with Terraform on AWS 🚀</p>
  </body>
</html>
EOF