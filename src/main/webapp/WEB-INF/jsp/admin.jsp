<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard | AVROTIDE</title>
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
            margin: 0;
            background: var(--bg);
            color: var(--text-main);
            font-family: 'Inter', sans-serif;
            min-height: 100vh;
        }

        .navbar {
            padding: 1.5rem 5%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid var(--border);
            background: rgba(10, 11, 16, 0.8);
            backdrop-filter: blur(12px);
            position: sticky; top: 0; z-index: 100;
        }

        .logo {
            font-family: 'Outfit', sans-serif;
            font-size: 1.5rem;
            font-weight: 700;
            letter-spacing: 2px;
            color: var(--text-main);
            text-decoration: none;
        }

        .nav-links a {
            color: var(--text-dim);
            text-decoration: none;
            margin-left: 2rem;
            font-size: 0.9rem;
            letter-spacing: 1px;
            transition: color 0.3s ease;
        }

        .nav-links a:hover, .nav-links a.active {
            color: var(--primary);
        }

        .container {
            max-width: 1200px;
            margin: 4rem auto;
            padding: 0 5%;
        }

        .hero {
            margin-bottom: 4rem;
        }

        .hero h1 {
            font-family: 'Outfit', sans-serif;
            font-size: 3.5rem;
            margin: 0;
            background: linear-gradient(to right, #fff, var(--primary));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 2rem;
        }

        .admin-card {
            background: var(--surface);
            border: 1px solid var(--border);
            padding: 2.5rem;
            border-radius: 16px;
            text-decoration: none;
            color: inherit;
            transition: all 0.3s ease;
            display: flex;
            flex-direction: column;
            gap: 1rem;
        }

        .admin-card:hover {
            border-color: var(--primary);
            background: rgba(0, 229, 255, 0.02);
            transform: translateY(-5px);
        }

        .admin-card h2 {
            font-family: 'Outfit', sans-serif;
            font-size: 1.8rem;
            margin: 0;
        }

        .admin-card p {
            color: var(--text-dim);
            line-height: 1.6;
            margin: 0;
        }

        .admin-card i {
            font-size: 2rem;
            color: var(--primary);
        }

        .footer {
            margin-top: 8rem;
            padding: 4rem 5%;
            border-top: 1px solid var(--border);
            text-align: center;
            color: var(--text-dim);
            font-size: 0.8rem;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="/" class="logo">AVROTIDE</a>
        <div class="nav-links">
            <a href="/admin/dashboard" class="active">DASHBOARD</a>
            <a href="/admin/products">PRODUCTS</a>
            <a href="/admin/orders">ORDERS</a>
            <a href="/admin/users">USERS</a>
            <sec:authorize access="isAuthenticated()">
                <a href="/logout">LOGOUT</a>
            </sec:authorize>
        </div>
    </nav>

    <div class="container">
        <div class="hero">
            <h1>Command Centre</h1>
            <p style="color: var(--text-dim); font-size: 1.2rem; margin-top: 1rem;">Welcome back, Administrator. System status: OPTIMAL.</p>
        </div>

        <div class="grid">
            <a href="/admin/products" class="admin-card">
                <h2>Product Inventory</h2>
                <p>Manage your catalog, update pricing, and monitor stock levels across all categories.</p>
                <div style="margin-top: auto; color: var(--primary); font-weight: 600;">ACCESS MODULE &rarr;</div>
            </a>

            <a href="/admin/orders" class="admin-card">
                <h2>Order Management</h2>
                <p>Track incoming shipments, update delivery statuses, and manage customer fulfillment.</p>
                <div style="margin-top: auto; color: var(--primary); font-weight: 600;">ACCESS MODULE &rarr;</div>
            </a>

            <a href="/admin/users" class="admin-card">
                <h2>User Database</h2>
                <p>Monitor user activity, manage account permissions, and review customer profiles.</p>
                <div style="margin-top: auto; color: var(--primary); font-weight: 600;">ACCESS MODULE &rarr;</div>
            </a>
        </div>
    </div>

    <footer class="footer">
        &copy; 2026 AVROTIDE SYSTEMS. ALL RIGHTS RESERVED.
    </footer>
</body>
</html>
