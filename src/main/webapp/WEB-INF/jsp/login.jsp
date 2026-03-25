<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Access | AVROTIDE</title>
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
            display: flex; justify-content: center; align-items: center; min-height: 100vh;
        }

        .login-card {
            width: 100%; max-width: 400px; padding: 3rem;
            background: var(--surface); border: 1px solid var(--border);
            border-radius: 24px; backdrop-filter: blur(12px); box-shadow: 0 20px 50px rgba(0,0,0,0.5);
        }

        .logo { font-family: 'Outfit', sans-serif; font-size: 1.5rem; font-weight: 700; letter-spacing: 4px; text-align: center; margin-bottom: 3rem; display: block; text-decoration: none; color: #fff; }

        h2 { font-family: 'Outfit', sans-serif; font-size: 1.8rem; margin-bottom: 0.5rem; text-align: center; }
        .subtitle { color: var(--text-dim); font-size: 0.9rem; text-align: center; margin-bottom: 2.5rem; }

        .form-group { margin-bottom: 1.5rem; }
        label { display: block; margin-bottom: 0.5rem; font-size: 0.75rem; text-transform: uppercase; letter-spacing: 1px; color: var(--text-dim); }

        input {
            width: 100%; padding: 1rem; background: #111827;
            border: 1px solid var(--border); border-radius: 12px; color: white;
            font-family: inherit; font-size: 1rem; box-sizing: border-box; transition: border-color 0.3s;
        }

        input:focus { border-color: var(--primary); outline: none; }

        .btn {
            width: 100%; padding: 1rem; background: var(--primary); color: #000;
            border: none; border-radius: 12px; font-weight: 700; font-size: 1rem;
            cursor: pointer; transition: all 0.3s ease; margin-top: 1rem;
        }

        .btn:hover { transform: translateY(-2px); box-shadow: 0 10px 30px rgba(0, 229, 255, 0.3); }

        .error { color: #ff4444; font-size: 0.85rem; text-align: center; margin-bottom: 1.5rem; }

        .footer-link { text-align: center; margin-top: 2rem; font-size: 0.85rem; color: var(--text-dim); }
        .footer-link a { color: var(--primary); text-decoration: none; font-weight: 600; }
    </style>
</head>
<body>
    <div class="login-card">
        <a href="/" class="logo">AVROTIDE</a>
        <h2>Welcome Back</h2>
        <div class="subtitle">Enter your credentials to access the system</div>

        <c:if test="${param.error != null}">
            <div class="error">Invalid credentials. Please verify and retry.</div>
        </c:if>

        <form action="/login" method="POST">
            <div class="form-group">
                <label>Email Identity</label>
                <input type="email" name="username" required placeholder="name@example.com">
            </div>
            <div class="form-group">
                <label>Access Key</label>
                <input type="password" name="password" required placeholder="••••••••">
            </div>
            <button type="submit" class="btn">INITIALIZE ACCESS</button>
        </form>

        <div class="footer-link">
            No identity yet? <a href="/register">Create Account</a>
        </div>
    </div>
</body>
</html>
