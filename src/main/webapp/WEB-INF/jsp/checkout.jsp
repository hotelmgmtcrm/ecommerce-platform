<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Checkout | AVROTIDE</title>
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

        .container { max-width: 600px; margin: 4rem auto; padding: 0 5%; }

        .summary-card {
            text-align: center; margin-bottom: 4rem; padding: 2rem;
            background: var(--surface); border: 1px solid var(--border); border-radius: 20px;
        }
        .summary-card p { color: var(--text-dim); margin-bottom: 0.5rem; text-transform: uppercase; font-size: 0.8rem; letter-spacing: 1px; }
        .summary-value { font-family: 'Outfit', sans-serif; font-size: 3.5rem; font-weight: 700; color: var(--primary); }

        .form-card {
            background: var(--surface); border: 1px solid var(--border);
            padding: 3rem; border-radius: 20px; backdrop-filter: blur(10px);
        }

        h2 { font-family: 'Outfit', sans-serif; font-size: 2rem; margin-bottom: 2rem; }

        .form-group { margin-bottom: 1.5rem; }
        label { display: block; margin-bottom: 0.5rem; font-size: 0.8rem; color: var(--text-dim); text-transform: uppercase; }

        input, textarea {
            width: 100%; padding: 1rem; background: #111827;
            border: 1px solid var(--border); border-radius: 12px; color: white;
            font-family: inherit; font-size: 1rem; box-sizing: border-box;
        }

        input:focus, textarea:focus { border-color: var(--primary); outline: none; }

        .submit-btn {
            width: 100%; padding: 1.2rem; background: var(--primary); color: #000;
            border: none; border-radius: 12px; font-weight: 700;
            cursor: pointer; font-size: 1.1rem; transition: transform 0.2s; margin-top: 1rem;
        }

        .submit-btn:hover { transform: translateY(-3px); box-shadow: 0 10px 30px rgba(0, 229, 255, 0.3); }
    </style>
</head>
<body>
    <nav class="navbar">
        <a href="/" class="logo">AVROTIDE</a>
        <a href="/cart" style="color: var(--text-dim); text-decoration: none; font-size: 0.8rem;">BACK TO BAG</a>
    </nav>

    <div class="container">
        <div class="summary-card">
            <p>Total Finalization</p>
            <div class="summary-value">$${total}</div>
        </div>

        <div class="form-card">
            <h2>Fulfillment Points</h2>
            <form action="/place-order" method="POST">
                <div class="form-group">
                    <label>Full Identity</label>
                    <input type="text" name="name" placeholder="Name" required>
                </div>
                <div class="form-group">
                    <label>Contact Email</label>
                    <input type="email" name="email" placeholder="Email" required>
                </div>
                <div class="form-group">
                    <label>Destination Address</label>
                    <textarea name="address" rows="3" placeholder="Shipping Address" required></textarea>
                </div>
                <button type="submit" class="submit-btn">AUTHORIZE ORDER</button>
            </form>
        </div>
    </div>
</body>
</html>
