#!/bin/bash 
yum update -y 
 
# Install Httpd Services 
yum install -y httpd 
 
# Start and enable Apache to run on boot 
systemctl start httpd 
systemctl enable httpd 
 
# Create a simple HTML file in the root directory 
cat <<'EOF' > /var/www/html/index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Apache Web Server</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #0f172a, #1e3a8a, #2563eb);
            color: white;
            overflow: hidden;
        }

        .container {
            text-align: center;
            padding: 50px;
            border-radius: 20px;
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.3);
            animation: fadeIn 1.5s ease;
        }

        h1 {
            font-size: 48px;
            margin-bottom: 15px;
            animation: slideDown 1s ease;
        }

        p {
            font-size: 20px;
            color: #dbeafe;
            margin-bottom: 25px;
            animation: slideUp 1.2s ease;
        }

        .status {
            display: inline-block;
            padding: 12px 25px;
            border-radius: 30px;
            background: #22c55e;
            font-weight: bold;
            animation: pulse 2s infinite;
        }

        .server {
            margin-top: 25px;
            font-size: 16px;
            color: #bfdbfe;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: scale(0.8);
            }
            to {
                opacity: 1;
                transform: scale(1);
            }
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-40px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(40px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes pulse {
            0%, 100% {
                transform: scale(1);
            }
            50% {
                transform: scale(1.08);
            }
        }
    </style>
</head>

<body>

    <div class="container">
        <h1>This is root page</h1>

        <p>Apache Web Server is running successfully.</p>

        <div class="status">
            ● Server Online
        </div>

        <div class="server">
            Powered by Apache HTTP Server
        </div>
    </div>

</body>
</html>
EOF