#!/bin/bash
set -e

dnf update -y || yum update -y
dnf install -y httpd || yum install -y httpd
systemctl enable --now httpd

cat > /var/www/html/index.html <<'EOF'
<!DOCTYPE html>
<html>
<head>
    <title>CloudFolks HUB</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #eaf2f8;
            text-align: center;
            margin: 0;
            padding: 50px;
        }

        .container {
            background: white;
            padding: 40px;
            border-radius: 12px;
            max-width: 500px;
            margin: 50px auto;
            box-shadow: 0 4px 10px #ccc;
        }

        h1 {
            color: #1565c0;
        }

        p {
            color: #555;
            font-size: 18px;
        }

        .status {
            color: green;
            font-weight: bold;
        }
    </style>
</head>

<body>
    <div class="container">
        <h1>Welcome to CloudFolks HUB</h1>

        <p>Cloud Infrastructure</p>

        <p class="status">Apache Server is Online</p>

        <p>Cloud • Compute • Connect</p>
    </div>
</body>
</html>
EOF

systemctl restart httpd
