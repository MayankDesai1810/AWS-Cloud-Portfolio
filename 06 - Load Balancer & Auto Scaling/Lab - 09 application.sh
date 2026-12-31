#!/bin/bash
# Amazon Linux 2023 uses dnf instead of yum (yum is just a symlink now)
sudo dnf update -y
sudo dnf install -y python3 python3-pip stress

# 1. Create a Python Virtual Environment (Fixes AL2023 Pip restrictions)
python3 -m venv /home/ec2-user/cmonitor_env
source /home/ec2-user/cmonitor_env/bin/activate
pip3 install flask psutil Flask-Cors

# 2. Create the Flask app
cat << 'EOF' > /home/ec2-user/app.py
from flask import Flask, render_template, jsonify
from flask_cors import CORS
import psutil
import subprocess

app = Flask(__name__)
CORS(app)
stress_process = None

@app.route('/')
def index():
    return render_template('index.html')

@app.route('/cpu_percentage')
def cpu_percentage():
    return jsonify(cpu=psutil.cpu_percent(interval=2))

@app.route('/increase_load')
def increase_load():
    global stress_process
    if not stress_process:
        stress_process = subprocess.Popen(['stress', '--cpu', '1'])
    return jsonify(status='Load Increased')

@app.route('/cancel_load')
def cancel_load():
    global stress_process
    if stress_process:
        subprocess.run(['pkill', 'stress'])
        stress_process = None
    return jsonify(status='Load Cancelled')

if __name__ == "__main__":
    app.run(host='0.0.0.0', port=8080)
EOF

# 3. Create the HTML template
mkdir -p /home/ec2-user/templates
cat << 'EOF' > /home/ec2-user/templates/index.html
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CloudFolks HUB - CPU Monitor</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap');
        
        body {
            margin: 0;
            padding: 0;
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(45deg, #1e3c72, #2a5298, #6dd5ed, #2193b0);
            background-size: 400% 400%;
            animation: gradientBG 15s ease infinite;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            color: #ffffff;
        }

        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }

        .glass-card {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            border-radius: 20px;
            border: 1px solid rgba(255, 255, 255, 0.2);
            box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.3);
            padding: 40px;
            text-align: center;
            width: 380px;
            transition: transform 0.3s ease;
        }

        .glass-card:hover {
            transform: translateY(-5px);
        }

        h1 {
            margin-top: 0;
            font-weight: 600;
            font-size: 26px;
            letter-spacing: 1px;
            text-shadow: 0 2px 4px rgba(0,0,0,0.2);
        }

        a {
            color: #fff;
            text-decoration: none;
            font-weight: 300;
            opacity: 0.8;
            transition: opacity 0.3s, text-shadow 0.3s;
        }

        a:hover {
            opacity: 1;
            text-shadow: 0 0 8px rgba(255,255,255,0.6);
        }

        .cpu-container {
            margin: 40px 0;
            position: relative;
        }

        .cpu-circle {
            width: 160px;
            height: 160px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto;
            position: relative;
            box-shadow: inset 0 0 20px rgba(0,0,0,0.2), 0 0 15px rgba(255,255,255,0.1);
            transition: background 0.5s ease;
        }

        .cpu-circle::before {
            content: "";
            position: absolute;
            inset: 12px;
            background: rgba(255,255,255,0.05);
            border-radius: 50%;
            backdrop-filter: blur(8px);
            -webkit-backdrop-filter: blur(8px);
            box-shadow: inset 0 0 10px rgba(0,0,0,0.1);
        }

        .cpu-text {
            position: relative;
            font-size: 36px;
            font-weight: 600;
            z-index: 1;
            text-shadow: 0 2px 4px rgba(0,0,0,0.3);
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0% { opacity: 0.8; }
            50% { opacity: 1; }
            100% { opacity: 0.8; }
        }

        .button-group {
            display: flex;
            gap: 15px;
            justify-content: center;
            margin-bottom: 20px;
        }

        .btn {
            background: rgba(255, 255, 255, 0.15);
            border: 1px solid rgba(255, 255, 255, 0.4);
            padding: 12px 20px;
            border-radius: 50px;
            color: #fff;
            font-size: 14px;
            font-weight: 400;
            cursor: pointer;
            transition: all 0.3s ease;
            outline: none;
            font-family: inherit;
            flex: 1;
        }

        .btn:hover:not(:disabled) {
            background: rgba(255, 255, 255, 0.25);
            box-shadow: 0 0 15px rgba(255, 255, 255, 0.4);
            transform: translateY(-2px);
        }

        .btn:active:not(:disabled) {
            transform: translateY(1px);
        }

        .btn-danger:hover:not(:disabled) {
            background: rgba(255, 99, 132, 0.4);
            border-color: rgba(255, 99, 132, 0.8);
            box-shadow: 0 0 15px rgba(255, 99, 132, 0.4);
        }

        .btn:disabled {
            opacity: 0.6;
            cursor: not-allowed;
        }

        .footer {
            margin-top: 10px;
            font-size: 12px;
            opacity: 0.6;
            font-weight: 300;
        }
    </style>
</head>
<body>
    <div class="glass-card">
        <h1>CloudFolks HUB</h1>
        <a href="https://cloudfolkshub.com" target="_blank">Visit our Website</a>
        
        <div class="cpu-container">
            <div class="cpu-circle" id="cpu-circle" style="background: conic-gradient(rgba(255,255,255,0.9) 0%, rgba(255,255,255,0.1) 0%);">
                <span class="cpu-text" id="cpu-text">...</span>
            </div>
        </div>

        <div class="button-group">
            <button id="increase-btn" class="btn" onclick="increaseLoad()">Increase Load</button>
            <button id="cancel-btn" class="btn btn-danger" onclick="cancelLoad()">Cancel Load</button>
        </div>
        
        <div class="footer">Powered by CloudFolks HUB</div>
    </div>

    <script>
        async function fetchCPU() {
            try {
                const response = await fetch('/cpu_percentage');
                const data = await response.json();
                
                const cpuText = document.getElementById('cpu-text');
                const cpuCircle = document.getElementById('cpu-circle');
                
                // Update Text
                cpuText.innerText = data.cpu + '%';
                
                // Update Circle Gradient (Glass style)
                const deg = (data.cpu / 100) * 360;
                let color = 'rgba(110, 231, 183, 0.9)'; // Green-ish for low
                if(data.cpu > 50) color = 'rgba(251, 191, 36, 0.9)'; // Yellow for medium
                if(data.cpu > 80) color = 'rgba(239, 68, 68, 0.9)'; // Red for high
                
                cpuCircle.style.background = `conic-gradient(${color} ${deg}deg, rgba(255,255,255,0.1) 0deg)`;
                cpuText.style.animation = 'none'; // Stop pulsing once loaded
            } catch (err) {
                console.error('Error fetching CPU percentage:', err);
            }
        }

        async function increaseLoad() {
            const btn = document.getElementById('increase-btn');
            const originalText = btn.innerText;
            btn.innerText = 'Loading...';
            btn.disabled = true;
            
            try {
                await fetch('/increase_load');
            } catch (err) {
                console.error(err);
            } finally {
                btn.innerText = originalText;
                btn.disabled = false;
            }
        }

        async function cancelLoad() {
            const btn = document.getElementById('cancel-btn');
            const originalText = btn.innerText;
            btn.innerText = 'Cancelling...';
            btn.disabled = true;

            try {
                await fetch('/cancel_load');
            } catch (err) {
                console.error(err);
            } finally {
                btn.innerText = originalText;
                btn.disabled = false;
            }
        }

        // Fetch immediately, then poll every 2.5 seconds
        fetchCPU();
        setInterval(fetchCPU, 2500);
    </script>
</body>
</html>
EOF

# Set the correct permissions
sudo chown -R ec2-user:ec2-user /home/ec2-user/

# 4. Create a systemd service instead of using nohup for reliability
sudo cat << 'EOF' > /etc/systemd/system/cloudfolks-monitor.service
[Unit]
Description=CloudFolks CPU Monitor Flask App
After=network.target

[Service]
User=ec2-user
WorkingDirectory=/home/ec2-user
ExecStart=/home/ec2-user/cmonitor_env/bin/python /home/ec2-user/app.py
Restart=always

[Install]
WantedBy=multi-user.target
EOF

# Start and enable the service on boot
sudo systemctl daemon-reload
sudo systemctl enable cloudfolks-monitor.service
sudo systemctl start cloudfolks-monitor.service