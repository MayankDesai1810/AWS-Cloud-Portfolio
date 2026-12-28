#!/bin/bash 
yum update -y 
 
# Install Httpd Services 
yum install -y httpd 
 
# Start and enable Apache to run on boot 
systemctl start httpd 
systemctl enable httpd 
 
# Create a Directory for /azure path 
mkdir /var/www/html/azure 
 
# Create a simple HTML file in the /var/www/html/azure/ Directory 
cat <<'EOF' > /var/www/html/azure/index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Azure Page</title>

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
            background: linear-gradient(120deg, #0078d4, #00a4ef, #004578);
            background-size: 300% 300%;
            animation: backgroundMove 8s ease infinite;
            color: white;
            overflow: hidden;
        }

        .container {
            width: 90%;
            max-width: 750px;
            padding: 55px 40px;
            text-align: center;
            background: rgba(255, 255, 255, 0.12);
            border: 2px solid rgba(255, 255, 255, 0.3);
            border-radius: 25px;
            backdrop-filter: blur(12px);
            box-shadow: 0 25px 60px rgba(0, 0, 0, 0.3);
            animation: zoomIn 1.2s ease;
        }

        .azure-logo {
            font-size: 65px;
            margin-bottom: 20px;
            animation: rotateCloud 4s ease-in-out infinite;
        }

        h1 {
            font-size: 48px;
            margin-bottom: 15px;
            letter-spacing: 2px;
        }

        p {
            font-size: 20px;
            color: #e0f2fe;
            line-height: 1.6;
        }

        .badge {
            display: inline-block;
            margin-top: 30px;
            padding: 12px 28px;
            border-radius: 50px;
            background: white;
            color: #0078d4;
            font-weight: bold;
            animation: glow 2s infinite;
        }

        .path {
            margin-top: 25px;
            font-family: monospace;
            font-size: 16px;
            color: #dbeafe;
        }

        @keyframes backgroundMove {
            0% {
                background-position: 0% 50%;
            }

            50% {
                background-position: 100% 50%;
            }

            100% {
                background-position: 0% 50%;
            }
        }

        @keyframes zoomIn {
            from {
                opacity: 0;
                transform: scale(0.7);
            }

            to {
                opacity: 1;
                transform: scale(1);
            }
        }

        @keyframes rotateCloud {
            0%, 100% {
                transform: translateY(0) rotate(0deg);
            }

            50% {
                transform: translateY(-15px) rotate(5deg);
            }
        }

        @keyframes glow {
            0%, 100% {
                box-shadow: 0 0 10px rgba(255, 255, 255, 0.4);
            }

            50% {
                box-shadow: 0 0 30px rgba(255, 255, 255, 0.9);
            }
        }
    </style>
</head>

<body>

    <div class="container">

        <div class="azure-logo">☁</div>

        <h1>Azure Page</h1>

        <p>
            This is the Azure Page served at the
            <strong>/azure</strong> path.
        </p>

        <div class="badge">
            ● Azure Web Server
        </div>

        <div class="path">
            http://your-server-ip/azure/
        </div>

    </div>

</body>
</html>
EOF