<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Success | AVROTIDE</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&family=Outfit:wght@300;500;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #00e5ff;
            --bg: #0a0b10;
            --surface: rgba(255, 255, 255, 0.03);
            --border: rgba(255, 255, 255, 0.08);
            --text-main: #f8fafc;
            --text-dim: #94a3b8;
        }

        body {
            margin: 0; padding: 0; font-family: 'Inter', sans-serif;
            background-color: var(--bg); color: var(--text-main);
            display: flex; flex-direction: column; justify-content: center; align-items: center;
            height: 100vh; text-align: center; overflow: hidden;
        }

        .icon { font-size: 5rem; color: var(--primary); margin-bottom: 2rem; animation: pulse 2.5s infinite; }

        h1 { font-family: 'Outfit', sans-serif; font-size: 3.5rem; margin-bottom: 1rem; color: #fff; }
        p { color: var(--text-dim); font-size: 1.1rem; max-width: 500px; margin-bottom: 3rem; line-height: 1.6; }

        .btn {
            padding: 1.2rem 3rem; background: var(--primary); color: #000;
            text-decoration: none; border-radius: 12px; font-weight: 700;
            transition: all 0.3s ease; letter-spacing: 1px;
        }

        .btn:hover { transform: translateY(-5px); box-shadow: 0 10px 40px rgba(0, 229, 255, 0.3); }

        @keyframes pulse {
            0% { transform: scale(1); opacity: 1; text-shadow: 0 0 0 rgba(0, 229, 255, 0); }
            50% { transform: scale(1.1); opacity: 0.8; text-shadow: 0 0 30px rgba(0, 229, 255, 0.5); }
            100% { transform: scale(1); opacity: 1; text-shadow: 0 0 0 rgba(0, 229, 255, 0); }
        }

        .bg-glow {
            position: absolute; top: 50%; left: 50%; transform: translate(-50%, -50%);
            width: 400px; height: 400px; background: radial-gradient(circle, rgba(0, 229, 255, 0.05) 0%, transparent 70%);
            z-index: -1;
        }
    </style>
</head>
<body>
    <div class="bg-glow"></div>
    <div class="icon">✴︎</div>
    <h1>${message}</h1>
    <p>Your requisition has been authorized and is currently being processed by our collective. A confirmation breakdown has been dispatched to your digital identity.</p>
    <a href="/shop" class="btn">CONTINUE EXPLORING</a>
</body>
</html>
