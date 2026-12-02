<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    AdminBean abean = (AdminBean)session.getAttribute("abean");
    String data = (String)request.getAttribute("msg");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Admin Panel</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', sans-serif;
    }

    body {
        background: linear-gradient(135deg, #232526, #414345);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        color: white;
    }

    .card {
        width: 700px;
        background: rgba(255,255,255,0.08);
        backdrop-filter: blur(12px);
        border-radius: 15px;
        padding: 30px;
        text-align: center;
        box-shadow: 0 8px 30px rgba(0,0,0,0.6);
    }

    .title {
        font-size: 26px;
        margin-bottom: 10px;
    }

    .subtitle {
        font-size: 18px;
        margin-bottom: 20px;
        color: #ddd;
    }

    .msg {
        background: rgba(0, 200, 100, 0.2);
        border: 1px solid rgba(0, 200, 100, 0.6);
        padding: 12px;
        border-radius: 10px;
        margin-bottom: 25px;
        font-weight: 500;
    }

    .actions {
        display: flex;
        justify-content: center;
        gap: 20px;
    }

    .btn {
        padding: 12px 22px;
        border-radius: 25px;
        text-decoration: none;
        font-size: 15px;
        color: white;
        transition: 0.3s;
    }

    .add { background: #00c6ff; }
    .view { background: #28a745; }
    .logout { background: #ff4d4d; }

    .btn:hover {
        transform: scale(1.05);
        opacity: 0.9;
    }

</style>

</head>

<body>

<div class="card">

    <div class="title">
        👋 Hello <b><%= abean.getA_fname() %></b>
    </div>

    <div class="subtitle">
        Admin Control Panel
    </div>

    <% if(data != null){ %>
        <div class="msg">
            ✅ <%= data %>
        </div>
    <% } %>

    <div class="actions">
        <a href="AddProduct.html" class="btn add">➕ Add Product</a>
        <a href="view1" class="btn view">📋 View Products</a>
        <a href="logout" class="btn logout">🚪 Logout</a>
    </div>

</div>

</body>
</html>