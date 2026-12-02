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
        background: linear-gradient(135deg, #0f2027, #203a43, #2c5364);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        color: white;
    }

    .container {
        width: 750px;
        background: rgba(255,255,255,0.1);
        backdrop-filter: blur(10px);
        border-radius: 15px;
        padding: 30px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.5);
        text-align: center;
    }

    .welcome {
        font-size: 24px;
        margin-bottom: 10px;
    }

    .message {
        background: rgba(0,255,150,0.2);
        border: 1px solid rgba(0,255,150,0.5);
        padding: 12px;
        border-radius: 10px;
        margin: 15px 0;
        font-weight: 500;
    }

    .actions {
        margin-top: 25px;
        display: flex;
        justify-content: center;
        gap: 20px;
    }

    .btn {
        padding: 12px 20px;
        border-radius: 25px;
        text-decoration: none;
        font-size: 15px;
        transition: 0.3s;
        color: white;
    }

    .add {
        background: #00c6ff;
    }

    .view {
        background: #28a745;
    }

    .logout {
        background: #ff4d4d;
    }

    .btn:hover {
        transform: scale(1.05);
        opacity: 0.9;
    }

</style>

</head>

<body>

<div class="container">

    <div class="welcome">
        👋 Hello <b><%= abean.getA_fname() %></b>
    </div>

    <% if(data != null){ %>
        <div class="message">
            ✅ <%= data %>
        </div>
    <% } %>

    <div class="actions">
        <a href="AddProduct.html" class="btn add">➕ Add Product</a>
        <a href="view1" class="btn view">📋 View Products</a>
        <a href="Logout" class="btn logout">🚪 Logout</a>
    </div>

</div>

</body>
</html>