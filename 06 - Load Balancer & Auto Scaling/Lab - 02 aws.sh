#!/bin/bash 
yum update -y 
 
# Install Httpd Services 
yum install -y httpd 
 
# Start and enable Apache to run on boot 
systemctl start httpd 
systemctl enable httpd 
 
# Create a Directory for /aws path 
mkdir /var/www/html/aws 
 
# Create a simple HTML file in the /var/www/html/aws/ Directory 
cat <<'EOF' > /var/www/html/aws/index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AWS Page</title>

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
            background: #111827;
            color: white;
        }

        .card {
            width: 90%;
            max-width: 700px;
            padding: 60px 40px;
            text-align: center;
            border: 1px solid #374151;
            border-radius: 15px;
            background: #1f2937;
            box-shadow: 0 15px 40px rgba(0, 0, 0, 0.4);
            animation: appear 1s ease-out;
        }

        .aws-icon {
            font-size: 60px;
            margin-bottom: 20px;
            animation: float 3s ease-in-out infinite;
        }

        h1 {
            font-size: 42px;
            margin-bottom: 20px;
        }

        p {
            font-size: 20px;
            color: #d1d5db;
            line-height: 1.6;
        }

        .path {
            display: inline-block;
            margin-top: 30px;
            padding: 12px 25px;
            border-radius: 8px;
            background: #374151;
            font-family: monospace;
            color: #fbbf24;
        }

        @keyframes appear {
            from {
                opacity: 0;
                transform: translateY(50px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes float {
            0%, 100% {
                transform: translateY(0);
            }

            50% {
                transform: translateY(-12px);
            }
        }
    </style>
</head>

<body>

    <div class="card">
        <div class="aws-icon">☁</div>

        <h1>AWS Page</h1>

        <p>This is the AWS Page served at the <strong>/aws</strong> path.</p>

        <div class="path">
            http://your-server-ip/aws/
        </div>
    </div>

</body>
</html>
EOF