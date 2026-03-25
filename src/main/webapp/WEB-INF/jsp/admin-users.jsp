<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Users | AVROTIDE</title>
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

        .role-badge { background: rgba(0, 229, 255, 0.1); color: var(--primary); padding: 0.3rem 0.8rem; border-radius: 20px; font-size: 0.7rem; font-weight: 600; text-transform: uppercase; }
        .role-badge.admin { background: rgba(255, 0, 0, 0.1); color: #ff6b6b; }

        .delete-btn { color: #ef4444; text-decoration: none; font-size: 0.85rem; font-weight: 600; }
        .delete-btn:hover { text-decoration: underline; }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="/" class="logo">AVROTIDE</a>
        <div class="nav-links">
            <a href="/admin/dashboard">DASHBOARD</a>
            <a href="/admin/products">PRODUCTS</a>
            <a href="/admin/orders">ORDERS</a>
            <a href="/admin/users" style="color: var(--primary)">USERS</a>
            <a href="/logout">LOGOUT</a>
        </div>
    </nav>

    <div class="container">
        <h1>Human Resources Ledger</h1>

        <table>
            <thead>
                <tr>
                    <th>Identifier</th>
                    <th>Full Identity</th>
                    <th>Electronic Mail</th>
                    <th>Classification</th>
                    <th>Vector Action</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="user" items="${users}">
                    <tr>
                        <td style="color: var(--text-dim);">#${user.id}</td>
                        <td style="font-weight: 600; font-family: 'Outfit', sans-serif;">${user.fullName}</td>
                        <td style="color: var(--text-dim);">${user.email}</td>
                        <td><span class="role-badge <c:if test='${user.role == \"ROLE_ADMIN\"}'>admin</c:if>">${user.role}</span></td>
                        <td>
                            <c:if test="${user.role != 'ROLE_ADMIN'}">
                                <a href="/admin/users/delete/${user.id}" class="delete-btn" onclick="return confirm('Securely delete this user?')">REMOVE ACCESS</a>
                            </c:if>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>
