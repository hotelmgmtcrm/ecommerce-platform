<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Account | AVROTIDE</title>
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
            padding-top: 100px;
        }

        .navbar {
            padding: 1.5rem 5%;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid var(--border);
            background: rgba(10, 11, 16, 0.8);
            backdrop-filter: blur(12px);
            position: fixed; top: 0; width: 100%; box-sizing: border-box; z-index: 100;
        }

        .logo {
            font-family: 'Outfit', sans-serif;
            font-size: 1.5rem;
            font-weight: 700;
            letter-spacing: 2px;
            color: #fff;
            text-decoration: none;
        }

        .nav-links a {
            color: var(--text-dim);
            text-decoration: none;
            margin-left: 2rem;
            font-size: 0.8rem;
            letter-spacing: 1px;
            transition: color 0.3s ease;
        }

        .nav-links a:hover {
            color: var(--primary);
        }

        .container {
            max-width: 1000px;
            margin: 0 auto;
            padding: 4rem 5%;
        }

        .profile-header {
            margin-bottom: 4rem;
        }

        .profile-header h1 {
            font-family: 'Outfit', sans-serif;
            font-size: 3rem;
            margin: 0;
        }

        .profile-header p {
            color: var(--text-dim);
            font-size: 1.1rem;
            margin-top: 0.5rem;
        }

        .section {
            margin-bottom: 5rem;
        }

        .section-title {
            font-family: 'Outfit', sans-serif;
            font-size: 1.5rem;
            margin-bottom: 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid var(--border);
            padding-bottom: 1rem;
        }

        .card-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 1.5rem;
        }

        .address-card {
            background: var(--surface);
            border: 1px solid var(--border);
            padding: 1.5rem;
            border-radius: 12px;
            position: relative;
            backdrop-filter: blur(8px);
        }

        .address-type {
            font-size: 0.7rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: var(--primary);
            margin-bottom: 0.5rem;
            font-weight: 600;
        }

        .address-details {
            font-size: 0.95rem;
            line-height: 1.6;
        }

        .btn-delete {
            position: absolute;
            top: 1rem;
            right: 1rem;
            color: #ef4444;
            text-decoration: none;
            font-size: 0.8rem;
            font-weight: 500;
        }

        .order-row {
            background: var(--surface);
            border: 1px solid var(--border);
            padding: 1.5rem;
            border-radius: 12px;
            margin-bottom: 1rem;
            display: grid;
            grid-template-columns: 1fr 1fr 1fr;
            align-items: center;
            backdrop-filter: blur(8px);
        }

        .order-info span {
            display: block;
        }

        .order-id { font-weight: 600; font-family: 'Outfit', sans-serif; font-size: 1.1rem; }
        .order-date { font-size: 0.8rem; color: var(--text-dim); }

        .order-status {
            font-size: 0.7rem;
            font-weight: 700;
            padding: 0.4rem 1rem;
            border-radius: 20px;
            text-transform: uppercase;
            background: rgba(255, 255, 255, 0.05);
            display: inline-block;
            text-align: center;
            justify-self: end;
            color: var(--primary);
            border: 1px solid var(--border);
        }

        .inline-form {
            background: var(--surface);
            padding: 2rem;
            border-radius: 16px;
            border: 1px solid var(--border);
            margin-bottom: 3rem;
        }

        .form-group label {
            display: block;
            font-size: 0.7rem;
            color: var(--text-dim);
            margin-bottom: 0.5rem;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .form-group input, .form-group select {
            width: 100%;
            background: #111827;
            border: 1px solid var(--border);
            color: #fff;
            padding: 1rem;
            border-radius: 10px;
            box-sizing: border-box;
            font-family: inherit;
        }

        .btn-save {
            background: var(--primary);
            color: #000;
            border: none;
            padding: 1rem 2rem;
            border-radius: 10px;
            font-weight: 700;
            cursor: pointer;
            transition: transform 0.2s;
        }

        .btn-save:hover { transform: translateY(-2px); box-shadow: 0 5px 20px rgba(0, 229, 255, 0.2); }

        .footer {
            margin-top: 8rem;
            padding: 4rem 5%;
            border-top: 1px solid var(--border);
            text-align: center;
            color: var(--text-dim);
            font-size: 0.8rem;
            letter-spacing: 1px;
        }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="/" class="logo">AVROTIDE</a>
        <div class="nav-links">
            <a href="/shop">COLLECTIONS</a>
            <sec:authorize access="hasRole('ADMIN')">
                <a href="/admin/dashboard" style="color: var(--primary)">DASHBOARD</a>
            </sec:authorize>
            <a href="/profile" style="color: white">ACCOUNT</a>
            <a href="/logout">LOGOUT</a>
        </div>
    </nav>

    <div class="container">
        <header class="profile-header">
            <h1>Welcome Back, ${user.fullName}</h1>
            <p>${user.email} | Membership Profile</p>
        </header>

        <section class="section">
            <div class="section-title">
                <span>Direct Access Points</span>
            </div>
            
            <form action="/profile/address/add" method="POST" class="inline-form">
                <div style="display: grid; grid-template-columns: 1fr 2fr auto; gap: 1.5rem; align-items: end;">
                    <div class="form-group">
                        <label>Location Class</label>
                        <select name="type">
                            <option value="HOME">HOME</option>
                            <option value="OFFICE">OFFICE</option>
                            <option value="WAREHOUSE">WAREHOUSE</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Shipping Vector</label>
                        <input type="text" name="details" placeholder="Full address details" required>
                    </div>
                    <button type="submit" class="btn-save">ADD POINT</button>
                </div>
            </form>

            <div class="card-grid">
                <c:forEach var="address" items="${addresses}">
                    <div class="address-card">
                        <a href="/profile/address/delete/${address.id}" class="btn-delete" onclick="return confirm('Remove access point?')">REMOVE</a>
                        <div class="address-type">${address.type}</div>
                        <div class="address-details">${address.details}</div>
                    </div>
                </c:forEach>
                <c:if test="${empty addresses}">
                    <div style="grid-column: 1/-1; text-align: center; padding: 2rem; color: var(--text-dim); font-size: 0.9rem;">
                        No access points recorded in your book.
                    </div>
                </c:if>
            </div>
        </section>

        <section class="section">
            <div class="section-title">History of Requisitions</div>
            <c:forEach var="order" items="${orders}">
                <div class="order-row">
                    <div class="order-info">
                        <span class="order-id">#${order.id}</span>
                        <span class="order-date">${order.orderDate}</span>
                    </div>
                    <div style="color: var(--primary); font-weight: 700; font-size: 1.2rem; text-align: center;">$${order.totalAmount}</div>
                    <div class="order-status">${order.status}</div>
                </div>
            </c:forEach>
            <c:if test="${empty orders}">
                <div style="text-align: center; padding: 4rem; background: var(--surface); border-radius: 12px; color: var(--text-dim); font-size: 0.9rem;">
                    You have no previous requisitions. <a href="/shop" style="color: var(--primary); text-decoration: none;">Explore the catalog.</a>
                </div>
            </c:if>
        </section>
    </div>

    <footer class="footer">
        &copy; 2026 AVROTIDE SYSTEMS. ALL RIGHTS RESERVED.
    </footer>
</body>
</html>
