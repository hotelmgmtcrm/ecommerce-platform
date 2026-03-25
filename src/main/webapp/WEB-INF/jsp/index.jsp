<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AVROTIDE | Premium Collective</title>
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
            overflow-x: hidden;
        }

        .navbar {
            padding: 1.5rem 5%; display: flex; justify-content: space-between; align-items: center;
            border-bottom: 1px solid var(--border); background: rgba(10, 11, 16, 0.8);
            backdrop-filter: blur(12px); position: fixed; top: 0; width: 100%; box-sizing: border-box; z-index: 100;
        }

        .logo { font-family: 'Outfit', sans-serif; font-size: 1.5rem; font-weight: 700; letter-spacing: 2px; color: #fff; text-decoration: none; }

        .nav-links a {
            color: var(--text-dim); text-decoration: none; margin-left: 2rem;
            font-size: 0.8rem; letter-spacing: 1px; transition: color 0.3s ease;
        }

        .nav-links a:hover { color: var(--primary); }

        .hero {
            height: 100vh; display: flex; flex-direction: column; justify-content: center; align-items: center;
            text-align: center; background: radial-gradient(circle at center, #111827 0%, #0a0b10 100%);
            padding: 0 5%;
        }

        .hero h1 {
            font-family: 'Outfit', sans-serif; font-size: 5.5rem; margin-bottom: 1rem; letter-spacing: -2px; line-height: 1;
            background: linear-gradient(to bottom, #fff, var(--primary)); -webkit-background-clip: text; -webkit-text-fill-color: transparent;
            animation: fadeIn 1.5s ease-out;
        }

        .hero p {
            font-size: 1.2rem; color: var(--text-dim); max-width: 600px; margin-bottom: 3rem;
            animation: fadeIn 2s ease-out;
        }

        .cta {
            padding: 1.2rem 3rem; background: var(--primary); color: #000;
            text-decoration: none; font-weight: 700; border-radius: 12px;
            letter-spacing: 1px; transition: all 0.3s ease;
            animation: slideUp 1s ease-out;
        }

        .cta:hover { transform: translateY(-5px); box-shadow: 0 10px 40px rgba(0, 229, 255, 0.3); }

        @keyframes fadeIn { from { opacity: 0; } to { opacity: 1; } }
        @keyframes slideUp { from { transform: translateY(50px); opacity: 0; } to { transform: translateY(0); opacity: 1; } }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="/" class="logo">AVROTIDE</a>
        <div class="nav-links">
            <a href="/shop">SHOP</a>
            <a href="/cart">BAG</a>
            <sec:authorize access="isAuthenticated()">
                <a href="/profile">ACCOUNT</a>
                <sec:authorize access="hasRole('ADMIN')">
                    <a href="/admin/dashboard" style="color: var(--primary)">DASHBOARD</a>
                </sec:authorize>
                <a href="/logout">LOGOUT</a>
            </sec:authorize>
            <sec:authorize access="!isAuthenticated()">
                <a href="/login">ACCESS</a>
            </sec:authorize>
        </div>
    </nav>

    <div class="hero">
        <h1>Elevate Everyday.</h1>
        <p>A curated collective of rare essentials designed for the discerning individual.</p>
        <a href="/shop" class="cta">EXPLORE COLLECTIONS</a>
    </div>
</body>
</html>
