#!/bin/bash

# ============================================================
# EC2 Amazon Linux - Apache Web Server
# ============================================================

yum update -y
yum install -y httpd

systemctl enable httpd
systemctl start httpd


# ============================================================
# Create Website
# ============================================================

cat > /var/www/html/index.html <<'EOF'
<!DOCTYPE html>
<html lang="en">

<head>

<meta charset="UTF-8">

<meta name="viewport"
      content="width=device-width, initial-scale=1.0">

<title>Ek Dost</title>

<style>

/* ==============================
   RESET
   ============================== */

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}


/* ==============================
   BODY
   ============================== */

body {

    min-height: 100vh;

    font-family:
        Arial,
        Helvetica,
        sans-serif;

    background:
        radial-gradient(
            circle at 20% 20%,
            #4338ca 0%,
            transparent 35%
        ),
        radial-gradient(
            circle at 80% 80%,
            #be185d 0%,
            transparent 30%
        ),
        #080b1a;

    color: white;

    display: flex;

    justify-content: center;

    align-items: center;

    padding: 30px;

    overflow-x: hidden;
}


/* ==============================
   BACKGROUND GLOW
   ============================== */

.glow {

    position: fixed;

    width: 400px;

    height: 400px;

    border-radius: 50%;

    background:
        rgba(236, 72, 153, 0.15);

    filter: blur(100px);

    animation: glowMove 6s infinite alternate;

    pointer-events: none;
}

@keyframes glowMove {

    from {
        transform: scale(0.8);
        opacity: 0.4;
    }

    to {
        transform: scale(1.2);
        opacity: 0.8;
    }
}


/* ==============================
   MAIN CONTAINER
   ============================== */

.container {

    width: 100%;

    max-width: 850px;

    position: relative;

    z-index: 5;
}


/* ==============================
   CARD
   ============================== */

.card {

    padding: 55px 50px;

    text-align: center;

    border-radius: 30px;

    background:
        rgba(255,255,255,0.08);

    border:
        1px solid rgba(255,255,255,0.18);

    backdrop-filter:
        blur(20px);

    -webkit-backdrop-filter:
        blur(20px);

    box-shadow:
        0 30px 80px
        rgba(0,0,0,0.55);

    animation:
        cardAppear 1.2s ease forwards;
}

@keyframes cardAppear {

    from {
        opacity: 0;

        transform:
            translateY(40px)
            scale(0.95);
    }

    to {
        opacity: 1;

        transform:
            translateY(0)
            scale(1);
    }
}


/* ==============================
   CSS HEART
   No emoji required
   ============================== */

.heart {

    width: 70px;

    height: 70px;

    position: relative;

    margin:
        0 auto 35px;

    transform:
        rotate(-45deg);

    background: #ec4899;

    animation:
        heartbeat 1.5s infinite;

    box-shadow:
        0 0 35px
        rgba(236,72,153,0.7);
}

.heart::before,
.heart::after {

    content: "";

    width: 70px;

    height: 70px;

    position: absolute;

    border-radius: 50%;

    background: #ec4899;
}

.heart::before {

    top: -35px;

    left: 0;
}

.heart::after {

    top: 0;

    left: 35px;
}

@keyframes heartbeat {

    0%,
    100% {
        transform:
            rotate(-45deg)
            scale(1);
    }

    50% {
        transform:
            rotate(-45deg)
            scale(1.12);
    }
}


/* ==============================
   HEADING
   ============================== */

h1 {

    font-size: 52px;

    margin-bottom: 35px;

    font-weight: 700;

    letter-spacing: -1px;
}

.pink {

    color: #f472b6;

    text-shadow:
        0 0 20px
        rgba(244,114,182,0.5);
}


/* ==============================
   POEM
   ============================== */

.poem {

    max-width: 700px;

    margin: auto;

    font-size: 20px;

    line-height: 1.9;

    color: #e5e7eb;
}

.poem p {

    margin-bottom: 18px;

    opacity: 0;

    animation:
        fadeIn 1s ease forwards;
}

.poem p:nth-child(1) {
    animation-delay: 0.4s;
}

.poem p:nth-child(2) {
    animation-delay: 0.8s;
}

.poem p:nth-child(3) {
    animation-delay: 1.2s;
}

.poem p:nth-child(4) {
    animation-delay: 1.6s;
}

.poem p:nth-child(5) {
    animation-delay: 2.0s;
}

.poem p:nth-child(6) {
    animation-delay: 2.4s;
}

.poem p:nth-child(7) {
    animation-delay: 2.8s;
}

@keyframes fadeIn {

    from {

        opacity: 0;

        transform:
            translateY(20px);
    }

    to {

        opacity: 1;

        transform:
            translateY(0);
    }
}


/* ==============================
   HIGHLIGHT
   ============================== */

.highlight {

    color: #fbcfe8;

    font-weight: bold;

    padding: 20px;

    margin: 25px 0;

    border-left:
        3px solid #ec4899;

    border-right:
        3px solid #ec4899;

    background:
        rgba(236,72,153,0.08);

    border-radius: 15px;
}


/* ==============================
   FOOTER
   ============================== */

.footer {

    margin-top: 40px;

    padding-top: 25px;

    border-top:
        1px solid
        rgba(255,255,255,0.12);

    color: #9ca3af;

    font-size: 12px;

    letter-spacing: 4px;
}


/* ==============================
   FLOATING DOTS
   ============================== */

.dot {

    position: fixed;

    width: 8px;

    height: 8px;

    border-radius: 50%;

    background: #f472b6;

    opacity: 0;

    animation:
        float 8s linear infinite;

    pointer-events: none;
}

.dot1 {
    left: 10%;
    bottom: -20px;
    animation-delay: 1s;
}

.dot2 {
    left: 30%;
    bottom: -20px;
    animation-delay: 3s;
}

.dot3 {
    left: 55%;
    bottom: -20px;
    animation-delay: 0s;
}

.dot4 {
    left: 75%;
    bottom: -20px;
    animation-delay: 2s;
}

.dot5 {
    left: 90%;
    bottom: -20px;
    animation-delay: 4s;
}

@keyframes float {

    0% {

        transform:
            translateY(0)
            scale(1);

        opacity: 0;
    }

    20% {
        opacity: 0.7;
    }

    80% {
        opacity: 0.3;
    }

    100% {

        transform:
            translateY(-100vh)
            scale(0.3);

        opacity: 0;
    }
}


/* ==============================
   MOBILE
   ============================== */

@media (max-width: 650px) {

    body {
        padding: 15px;
    }

    .card {
        padding: 40px 22px;
    }

    h1 {
        font-size: 36px;
    }

    .poem {
        font-size: 17px;

        line-height: 1.8;
    }

    .footer {
        font-size: 9px;

        letter-spacing: 2px;
    }
}

</style>

</head>


<body>

<div class="glow"></div>

<div class="dot dot1"></div>
<div class="dot dot2"></div>
<div class="dot dot3"></div>
<div class="dot dot4"></div>
<div class="dot dot5"></div>


<div class="container">

    <div class="card">

        <!-- CSS HEART -->
        <div class="heart"></div>


        <h1>
            Ek Dost...
            <span class="pink">Love</span>
        </h1>


        <div class="poem">

            <p>
                Usse chaha tha dil se,
                ek khoobsurat dua ki tarah.
            </p>

            <p>
                Uske saath jeena chaha tha,
                apni har wafa ki tarah.
            </p>

            <p>
                Aakhir keh hi diya usse,
                jo dil mein chhupa rakha tha.
            </p>

            <p class="highlight">

                Usne muskura kar keh diya:

                <br><br>

                "Tum bahut achhe ho...
                bas dost ho."

            </p>

            <p>
                Hum hans toh diye uski baat par.
            </p>

            <p>
                Magar us pal dil ne jaana...
            </p>

            <p>
                Jise hum apni mohabbat samajh baithe the,

                <br>

                Uske liye hum sirf
                <span class="pink">
                    ek dost
                </span>
                the.
            </p>

        </div>


        <div class="footer">

            SOME FEELINGS ARE BETTER LEFT UNSAID

        </div>

    </div>

</div>

</body>

</html>
EOF


# ============================================================
# Permissions
# ============================================================

chown -R apache:apache /var/www/html

chmod -R 755 /var/www/html


# ============================================================
# Restart Apache
# ============================================================

systemctl restart httpd


# ============================================================
# Verify
# ============================================================

systemctl is-active httpd