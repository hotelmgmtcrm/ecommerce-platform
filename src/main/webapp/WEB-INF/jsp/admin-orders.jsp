<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Orders | AVROTIDE</title>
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
            padding-top: 100px;
        }

        .navbar {
            padding: 1.5rem 5%; display: flex; justify-content: space-between; align-items: center;
            border-bottom: 1px solid var(--border); background: rgba(10, 11, 16, 0.8);
            backdrop-filter: blur(12px); position: fixed; top: 0; width: 100%; box-sizing: border-box; z-index: 100;
        }

        .logo { font-family: 'Outfit', sans-serif; font-size: 1.5rem; font-weight: 700; letter-spacing: 2px; color: #fff; text-decoration: none; }

        .nav-links a { color: var(--text-dim); text-decoration: none; margin-left: 2rem; font-size: 0.8rem; letter-spacing: 1px; transition: color 0.3s ease; }
        .nav-links a:hover { color: var(--primary); }

        .container { max-width: 1200px; margin: 0 auto; padding: 4rem 5%; }

        h1 { font-family: 'Outfit', sans-serif; font-size: 2.5rem; margin-bottom: 3rem; }

        table { width: 100%; border-collapse: collapse; background: var(--surface); border-radius: 16px; overflow: hidden; border: 1px solid var(--border); }
        th, td { padding: 1.5rem; text-align: left; border-bottom: 1px solid var(--border); }
        th { background: rgba(255, 255, 255, 0.05); color: var(--text-dim); text-transform: uppercase; font-size: 0.8rem; letter-spacing: 1px; }

        .order-id { font-family: 'Outfit', sans-serif; font-weight: 600; color: #fff; }
        .order-status {
            font-size: 0.75rem; font-weight: 700; text-transform: uppercase; letter-spacing: 1px;
            padding: 0.4rem 1rem; border-radius: 20px; border: 1px solid var(--border);
            background: rgba(255, 255, 255, 0.05); color: var(--primary);
        }

        form.status-form { display: flex; gap: 0.5rem; align-items: center; }
        select { background: #111827; color: white; border: 1px solid var(--border); padding: 0.5rem; border-radius: 8px; font-size: 0.8rem; }
        button.update-btn { background: var(--primary); color: #000; border: none; padding: 0.6rem 1rem; border-radius: 8px; font-weight: 700; cursor: pointer; transition: opacity 0.2s; font-size: 0.8rem; }
        button.update-btn:hover { opacity: 0.8; }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="/" class="logo">AVROTIDE</a>
        <div class="nav-links">
            <a href="/admin/dashboard">DASHBOARD</a>
            <a href="/admin/products">PRODUCTS</a>
            <a href="/admin/orders" style="color: var(--primary)">ORDERS</a>
            <a href="/admin/users">USERS</a>
            <a href="/logout">LOGOUT</a>
        </div>
    </nav>

    <div class="container">
        <h1>Fulfillment Ledger</h1>

        <table>
            <thead>
                <tr>
                    <th>Identifier</th>
                    <th>Customer</th>
                    <th>Destination</th>
                    <th>Status</th>
                    <th>Update Vector</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="order" items="${orders}">
                    <tr>
                        <td class="order-id">#${order.id}</td>
                        <td style="font-weight: 600;">${order.name}<br><span style="color: var(--text-dim); font-size: 0.8rem; font-weight: 400;">$${order.totalAmount}</span></td>
                        <td style="color: var(--text-dim); font-size: 0.85rem;">${order.address}</td>
                        <td><span class="order-status">${order.status}</span></td>
                        <td>
                            <form action="/admin/orders/status" method="POST" class="status-form">
                                <input type="hidden" name="orderId" value="${order.id}">
                                <select name="status">
                                    <c:forEach var="s" items="${statuses}">
                                        <option value="${s}" <c:if test="${order.status == s}">selected</c:if>>${s}</option>
                                    </c:forEach>
                                </select>
                                <button type="submit" class="update-btn">COMMIT</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>
