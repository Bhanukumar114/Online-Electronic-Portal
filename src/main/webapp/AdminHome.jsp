<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    AdminBean abean = (AdminBean)session.getAttribute("abean");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', sans-serif;
    }

    body {
        display: flex;
        height: 100vh;
        background: #f4f6f9;
    }

    /* Sidebar */
    .sidebar {
        width: 220px;
        background: #1e1e2f;
        color: white;
        padding: 20px;
    }

    .sidebar h2 {
        margin-bottom: 30px;
        text-align: center;
    }

    .menu a {
        display: block;
        padding: 12px;
        margin-bottom: 10px;
        color: white;
        text-decoration: none;
        border-radius: 8px;
        transition: 0.3s;
    }

    .menu a:hover {
        background: #5757ff;
    }

    /* Main Content */
    .main {
        flex: 1;
        display: flex;
        flex-direction: column;
    }

    .topbar {
        background: white;
        padding: 15px 25px;
        box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .welcome {
        font-size: 18px;
        color: #333;
    }

    .logout {
        text-decoration: none;
        background: #ff4d4d;
        color: white;
        padding: 8px 15px;
        border-radius: 20px;
        transition: 0.3s;
    }

    .logout:hover {
        background: #cc0000;
    }

    /* Dashboard Cards */
    .dashboard {
        padding: 30px;
        display: flex;
        gap: 20px;
    }

    .card {
        flex: 1;
        background: white;
        padding: 25px;
        border-radius: 15px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        text-align: center;
        transition: 0.3s;
    }

    .card:hover {
        transform: translateY(-5px);
    }

    .card h3 {
        margin-bottom: 10px;
        color: #444;
    }

    .card a {
        display: inline-block;
        margin-top: 10px;
        text-decoration: none;
        color: white;
        background: #5757ff;
        padding: 8px 15px;
        border-radius: 20px;
    }

</style>

</head>

<body>

<!-- Sidebar -->
<div class="sidebar">
    <h2>⚡ Admin</h2>
    <div class="menu">
        <a href="AddProduct.html">➕ Add Product</a>
        <a href="view1">📋 View Products</a>
        <a href="logout">🚪 Logout</a>
    </div>
</div>

<!-- Main Content -->
<div class="main">

    <!-- Topbar -->
    <div class="topbar">
        <div class="welcome">
            <% if(abean != null){ %>
                Welcome <b><%= abean.getA_fname() %></b>
            <% } else { %>
                Welcome Admin
            <% } %>
        </div>
        <a href="logout" class="logout">Logout</a>
    </div>

    <!-- Dashboard Cards -->
    <div class="dashboard">

        <div class="card">
            <h3>➕ Add Products</h3>
            <p>Create and manage new inventory items.</p>
            <a href="AddProduct.html">Go</a>
        </div>

        <div class="card">
            <h3>📋 View Products</h3>
            <p>Browse, update or delete products.</p>
            <a href="view1">Go</a>
        </div>

        <div class="card">
            <h3>📊 Analytics</h3>
            <p>Track performance and stock insights.</p>
            <a href="#">Coming Soon</a>
        </div>

    </div>

</div>

</body>
</html>