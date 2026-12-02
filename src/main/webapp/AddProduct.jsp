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
        background: linear-gradient(135deg, #11998e, #38ef7d);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .container {
        width: 800px;
        background: white;
        border-radius: 15px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.3);
        overflow: hidden;
    }

    .header {
        background: #222;
        color: white;
        padding: 20px;
        text-align: center;
        font-size: 22px;
    }

    .content {
        padding: 30px;
        text-align: center;
    }

    .success {
        background: #e6ffed;
        color: #2e7d32;
        padding: 15px;
        border-radius: 10px;
        margin-bottom: 20px;
        font-weight: bold;
    }

    .welcome {
        font-size: 20px;
        margin-bottom: 25px;
        color: #333;
    }

    .actions {
        display: flex;
        justify-content: center;
        gap: 20px;
    }

    .btn {
        padding: 12px 20px;
        border-radius: 25px;
        text-decoration: none;
        color: white;
        font-size: 15px;
        transition: 0.3s;
    }

    .add {
        background: #007bff;
    }

    .view {
        background: #28a745;
    }

    .logout {
        background: #dc3545;
    }

    .btn:hover {
        transform: scale(1.05);
        opacity: 0.9;
    }

    footer {
        text-align: center;
        padding: 10px;
        font-size: 13px;
        background: #f4f4f4;
    }

</style>

</head>

<body>

<div class="container">

    <div class="header">
        ⚡ Admin Control Panel
    </div>

    <div class="content">

        <% if(data != null){ %>
            <div class="success">
                <%= data %>
            </div>
        <% } %>

        <div class="welcome">
            Welcome <b>Mr. <%= abean.getA_fname() %></b>
        </div>

        <div class="actions">
            <a href="AddProduct.html" class="btn add">➕ Add Product</a>
            <a href="view1" class="btn view">📋 View Products</a>
            <a href="logout" class="btn logout">🚪 Logout</a>
        </div>

    </div>

    <footer>
        © 2026 Admin Dashboard | Smart Inventory System 🚀
    </footer>

</div>

</body>
</html>