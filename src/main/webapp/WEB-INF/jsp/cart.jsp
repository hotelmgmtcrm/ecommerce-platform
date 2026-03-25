<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bag | AVROTIDE</title>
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
            padding-top: 100px; min-height: 100vh;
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

        .container { max-width: 900px; margin: 0 auto; padding: 4rem 5%; }

        h2 { font-family: 'Outfit', sans-serif; font-size: 2.5rem; margin-bottom: 3rem; }

        .cart-item {
            display: grid; grid-template-columns: 1fr auto; align-items: center;
            padding: 2rem; background: var(--surface); border: 1px solid var(--border);
            border-radius: 16px; margin-bottom: 1.5rem; backdrop-filter: blur(8px);
        }

        .item-info h3 { font-family: 'Outfit', sans-serif; margin: 0 0 0.5rem 0; font-size: 1.2rem; }
        .item-info p { color: var(--text-dim); margin: 0; font-size: 0.9rem; }

        .item-price { font-size: 1.2rem; font-weight: 600; color: #fff; }

        .total-section {
            margin-top: 4rem; padding: 3rem; background: var(--surface); border: 1px solid var(--border);
            border-radius: 20px; text-align: right;
        }

        .total-label { color: var(--text-dim); font-size: 1rem; margin-right: 1.5rem; }
        .total-value { font-family: 'Outfit', sans-serif; font-size: 2.5rem; font-weight: 700; color: var(--primary); }

        .checkout-btn {
            display: inline-block; margin-top: 2rem; padding: 1.2rem 3rem;
            background: var(--primary); color: #000; font-weight: 700;
            text-decoration: none; border-radius: 12px; transition: all 0.3s ease;
        }

        .checkout-btn:hover { transform: translateY(-5px); box-shadow: 0 10px 40px rgba(0, 229, 255, 0.2); }

        .empty-msg { text-align: center; color: var(--text-dim); padding: 4rem 0; }
        .empty-msg a { color: var(--primary); text-decoration: none; font-weight: 600; }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="/" class="logo">AVROTIDE</a>
        <div class="nav-links">
            <a href="/shop">SHOP</a>
            <a href="/cart" style="color: var(--primary)">BAG</a>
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
        <h2>Your Selection</h2>
        
        <c:choose>
            <c:when test="${empty cartItems}">
                <div class="empty-msg">
                    <p style="font-size: 1.2rem; margin-bottom: 1.5rem;">Your collection is currently empty.</p>
                    <a href="/shop">EXPLORE THE SHOP &rarr;</a>
                </div>
            </c:when>
            <c:otherwise>
                <c:forEach var="item" items="${cartItems}">
                    <div class="cart-item">
                        <div class="item-info">
                            <h3>${item.product.name}</h3>
                            <p>Quantity: ${item.quantity}</p>
                        </div>
                        <div class="item-price">$${item.total}</div>
                    </div>
                </c:forEach>

                <div class="total-section">
                    <span class="total-label">Total Investment</span>
                    <span class="total-value">$${total}</span>
                    <br>
                    <a href="/checkout" class="checkout-btn">PROCEED TO FINALIZATION</a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</body>
</html>
