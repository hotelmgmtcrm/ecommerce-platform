<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${not empty product.id ? 'Edit' : 'New'} Product | AVROTIDE</title>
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
            margin: 0; background: var(--bg); color: var(--text-main);
            font-family: 'Inter', sans-serif; min-height: 100vh;
        }

        .navbar {
            padding: 1.5rem 5%; display: flex; justify-content: space-between; align-items: center;
            border-bottom: 1px solid var(--border); background: rgba(10, 11, 16, 0.8);
            backdrop-filter: blur(12px); position: sticky; top: 0; z-index: 100;
        }

        .logo { font-family: 'Outfit', sans-serif; font-size: 1.5rem; font-weight: 700; color: #fff; text-decoration: none; }

        .container { max-width: 600px; margin: 4rem auto; padding: 0 5%; }

        .form-card {
            background: var(--surface); border: 1px solid var(--border);
            padding: 3rem; border-radius: 20px; backdrop-filter: blur(10px);
        }

        h1 { font-family: 'Outfit', sans-serif; font-size: 2.5rem; margin-bottom: 2rem; }

        .form-group { margin-bottom: 1.5rem; }

        label { display: block; margin-bottom: 0.5rem; font-size: 0.8rem; text-transform: uppercase; color: var(--text-dim); }

        input, textarea, select {
            width: 100%; padding: 1rem; background: #111827;
            border: 1px solid var(--border); border-radius: 12px; color: white;
            font-family: inherit; font-size: 1rem; box-sizing: border-box;
        }

        input:focus { border-color: var(--primary); outline: none; }

        .submit-btn {
            width: 100%; padding: 1.2rem; background: var(--primary); color: #000;
            border: none; border-radius: 12px; font-weight: 600;
            cursor: pointer; font-size: 1.1rem; transition: transform 0.2s; margin-top: 1rem;
        }

        .submit-btn:hover { transform: translateY(-2px); }

        .back-link { display: block; text-align: center; margin-top: 2rem; color: var(--text-dim); text-decoration: none; font-size: 0.9rem; }
        .back-link:hover { color: #fff; }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="/" class="logo">AVROTIDE</a>
        <a href="/admin/products" style="color: var(--text-dim); text-decoration: none; font-size: 0.8rem;">BACK TO INVENTORY</a>
    </nav>

    <div class="container">
        <div class="form-card">
            <h1>${not empty product.id ? 'Refine Product' : 'New Entry'}</h1>
            <form action="/admin/products/save" method="POST">
                <input type="hidden" name="id" value="${product.id}">
                
                <div class="form-group">
                    <label>Designation</label>
                    <input type="text" name="name" value="${product.name}" placeholder="Product Name" required>
                </div>
                
                <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1rem;">
                    <div class="form-group">
                        <label>Valuation ($)</label>
                        <input type="number" step="0.01" name="price" value="${product.price}" placeholder="0.00" required>
                    </div>
                    <div class="form-group">
                        <label>Units in Stock</label>
                        <input type="number" name="stock" value="${product.stock}" placeholder="0" required>
                    </div>
                </div>

                <div class="form-group">
                    <label>Sector</label>
                    <select name="category" required>
                        <option value="Electronics" <c:if test="${product.category == 'Electronics'}">selected</c:if>>Electronics</option>
                        <option value="Fashion" <c:if test="${product.category == 'Fashion'}">selected</c:if>>Fashion</option>
                        <option value="Accessories" <c:if test="${product.category == 'Accessories'}">selected</c:if>>Accessories</option>
                        <option value="Living" <c:if test="${product.category == 'Living'}">selected</c:if>>Living</option>
                    </select>
                </div>

                <div class="form-group">
                    <label>Product Narrative</label>
                    <textarea name="description" rows="4" placeholder="Description">${product.description}</textarea>
                </div>

                <div class="form-group">
                    <label>Media Endpoint (URL)</label>
                    <input type="text" name="imageUrl" value="${product.imageUrl}" placeholder="https://">
                </div>

                <button type="submit" class="submit-btn">${not empty product.id ? 'UPDATE SYSTEM' : 'INITIALIZE PRODUCT'}</button>
            </form>
        </div>
        <a href="/admin/products" class="back-link">Abandon Changes</a>
    </div>
</body>
</html>
