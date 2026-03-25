<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Products | AVROTIDE</title>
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

        .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 3rem; }
        h1 { font-family: 'Outfit', sans-serif; font-size: 2.5rem; margin: 0; }

        .btn-new {
            background: var(--primary); color: #000; padding: 0.8rem 1.5rem;
            border-radius: 8px; text-decoration: none; font-weight: 700; font-size: 0.9rem;
            transition: all 0.3s ease;
        }
        .btn-new:hover { transform: translateY(-2px); box-shadow: 0 5px 20px rgba(0, 229, 255, 0.3); }

        table { width: 100%; border-collapse: collapse; background: var(--surface); border-radius: 16px; overflow: hidden; border: 1px solid var(--border); }
        th, td { padding: 1.5rem; text-align: left; border-bottom: 1px solid var(--border); }
        th { background: rgba(255, 255, 255, 0.05); color: var(--text-dim); text-transform: uppercase; font-size: 0.8rem; letter-spacing: 1px; }

        .actions a { margin-right: 1.5rem; color: var(--primary); text-decoration: none; font-size: 0.85rem; font-weight: 600; }
        .actions a.delete { color: #ef4444; }

        .category-badge { background: rgba(0, 229, 255, 0.1); color: var(--primary); padding: 0.3rem 0.8rem; border-radius: 20px; font-size: 0.75rem; font-weight: 600; }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="/" class="logo">AVROTIDE</a>
        <div class="nav-links">
            <a href="/admin/dashboard">DASHBOARD</a>
            <a href="/admin/products" style="color: var(--primary)">PRODUCTS</a>
            <a href="/admin/orders">ORDERS</a>
            <a href="/admin/users">USERS</a>
            <a href="/logout">LOGOUT</a>
        </div>
    </nav>

    <div class="container">
        <div class="header">
            <h1>Hardware Inventory</h1>
            <a href="/admin/products/new" class="btn-new">NEW REQUISITION</a>
        </div>

        <table>
            <thead>
                <tr>
                    <th>Identifier</th>
                    <th>Name</th>
                    <th>Category</th>
                    <th>Price</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="product" items="${products}">
                    <tr>
                        <td style="color: var(--text-dim);">#${product.id}</td>
                        <td style="font-weight: 600;">${product.name}</td>
                        <td><span class="category-badge">${product.category}</span></td>
                        <td style="font-weight: 700;">$${product.price}</td>
                        <td class="actions">
                            <a href="/admin/products/edit/${product.id}">EDIT</a>
                            <a href="/admin/products/delete/${product.id}" class="delete" onclick="return confirm('Securely delete this item?')">TERMINATE</a>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>
