<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    session.invalidate();
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Logout</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', sans-serif;
    }

    body {
        height: 100vh;
        background: linear-gradient(135deg, #ff416c, #ff4b2b);
        display: flex;
        justify-content: center;
        align-items: center;
        color: white;
    }

    .card {
        background: rgba(255,255,255,0.1);
        backdrop-filter: blur(10px);
        padding: 40px;
        border-radius: 15px;
        text-align: center;
        box-shadow: 0 10px 30px rgba(0,0,0,0.4);
        width: 500px;
    }

    .icon {
        font-size: 50px;
        margin-bottom: 15px;
    }

    .title {
        font-size: 26px;
        margin-bottom: 10px;
    }

    .subtitle {
        font-size: 16px;
        margin-bottom: 25px;
        opacity: 0.9;
    }

    .btn {
        padding: 12px 25px;
        border-radius: 25px;
        text-decoration: none;
        font-size: 15px;
        background: white;
        color: #ff416c;
        font-weight: bold;
        transition: 0.3s;
    }

    .btn:hover {
        transform: scale(1.05);
    }

</style>

<!-- Auto redirect -->
<meta http-equiv="refresh" content="3;url=index.html">

</head>

<body>

<div class="card">

    <div class="icon">🚪</div>

    <div class="title">
        Logged Out Successfully
    </div>

    <div class="subtitle">
        You have been securely logged out.<br>
        Redirecting to home page...
    </div>

    <a href="index.html" class="btn">Go to Home</a>

</div>

</body>
</html>