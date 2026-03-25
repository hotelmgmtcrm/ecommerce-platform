<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Collections | AVROTIDE</title>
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

        .nav-links a {
            color: var(--text-dim); text-decoration: none; margin-left: 2rem;
            font-size: 0.8rem; letter-spacing: 1px; transition: color 0.3s ease;
        }

        .nav-links a:hover { color: var(--primary); }

        .container { max-width: 1200px; margin: 0 auto; padding: 4rem 5%; }

        .header { margin-bottom: 4rem; }
        .header h2 { font-family: 'Outfit', sans-serif; font-size: 3rem; margin-bottom: 0.5rem; }
        .header p { color: var(--text-dim); font-size: 1.1rem; }

        .product-grid {
            display: grid; grid-template-columns: repeat(auto-fill, minmax(280px, 1fr)); gap: 2rem;
        }

        .product-card {
            background: var(--surface); border: 1px solid var(--border); border-radius: 16px;
            padding: 2rem; transition: all 0.3s ease; display: flex; flex-direction: column;
            backdrop-filter: blur(8px);
        }

        .product-card:hover {
            transform: translateY(-8px); border-color: var(--primary);
            box-shadow: 0 10px 40px rgba(0, 229, 255, 0.1);
        }

        .category {
            font-size: 0.7rem; color: var(--primary); text-transform: uppercase;
            letter-spacing: 1.5px; margin-bottom: 0.75rem; font-weight: 600;
        }

        .product-name { font-family: 'Outfit', sans-serif; font-size: 1.5rem; font-weight: 600; margin-bottom: 0.75rem; }
        .description { font-size: 0.9rem; color: var(--text-dim); line-height: 1.6; margin-bottom: 2rem; flex-grow: 1; }

        .price-row { display: flex; justify-content: space-between; align-items: center; border-top: 1px solid var(--border); padding-top: 1.5rem; }
        .price { font-size: 1.4rem; font-weight: 700; color: #fff; }

        .add-btn {
            background: transparent; color: var(--primary); border: 1px solid var(--primary);
            padding: 0.6rem 1.2rem; border-radius: 8px; font-weight: 600; font-size: 0.8rem;
            cursor: pointer; transition: all 0.2s; text-decoration: none;
        }

        .add-btn:hover { background: var(--primary); color: #000; }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="/" class="logo">AVROTIDE</a>
        <div class="nav-links">
            <a href="/shop" style="color: var(--primary)">SHOP</a>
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

    <div class="container">
        <div class="header">
            <h2>The Collection</h2>
            <p>Refined essentials for the modern minimalist.</p>
        </div>

        <div class="product-grid">
            <c:forEach var="product" items="${products}">
                <div class="product-card">
                    <span class="category">${product.category}</span>
                    <div class="product-name">${product.name}</div>
                    <p class="description">${product.description}</p>
                    <div class="price-row">
                        <span class="price">$${product.price}</span>
                        <a href="/add-to-cart/${product.id}" class="add-btn">ADD TO BAG</a>
                    </div>
                </div>
            </c:forEach>
        </div>
    </div>
</body>
</html>
