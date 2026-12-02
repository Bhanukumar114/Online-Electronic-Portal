<%@page import="com.pack1.ProductBean"%>
<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    AdminBean abean = (AdminBean)session.getAttribute("abean");
    ProductBean pb = (ProductBean)request.getAttribute("p_bean");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Edit Product</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', sans-serif;
    }

    body {
        background: linear-gradient(135deg, #667eea, #764ba2);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .container {
        width: 600px;
        background: white;
        border-radius: 15px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.3);
        overflow: hidden;
    }

    .header {
        background: #2c3e50;
        color: white;
        padding: 20px;
        text-align: center;
        font-size: 22px;
    }

    .content {
        padding: 30px;
    }

    .info {
        background: #f1f1f1;
        padding: 15px;
        border-radius: 10px;
        margin-bottom: 20px;
        font-size: 14px;
        color: #333;
    }

    .form-group {
        margin-bottom: 20px;
    }

    label {
        display: block;
        margin-bottom: 5px;
        color: #555;
        font-size: 14px;
    }

    input {
        width: 100%;
        padding: 10px;
        border-radius: 8px;
        border: 1px solid #ccc;
        outline: none;
        transition: 0.3s;
    }

    input:focus {
        border-color: #667eea;
        box-shadow: 0 0 5px rgba(102,126,234,0.5);
    }

    .btn {
        width: 100%;
        padding: 12px;
        border: none;
        border-radius: 25px;
        background: #667eea;
        color: white;
        font-size: 16px;
        cursor: pointer;
        transition: 0.3s;
    }

    .btn:hover {
        background: #764ba2;
        transform: scale(1.03);
    }

    .footer {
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
        ✏ Edit Product
    </div>

    <div class="content">

        <div class="info">
            Admin: <b><%= abean.getA_fname() %></b><br>
            Editing Product Code: <b><%= pb.getP_code() %></b>
        </div>

        <form action="update" method="post">

            <div class="form-group">
                <label>Product Price (₹)</label>
                <input type="number" name="pprice" value="<%= pb.getP_price() %>" required>
            </div>

            <div class="form-group">
                <label>Product Quantity</label>
                <input type="number" name="pqty" value="<%= pb.getP_qty() %>" required>
            </div>

            <input type="hidden" name="pcode" value="<%= pb.getP_code() %>">

            <button type="submit" class="btn">Update Product</button>

        </form>

    </div>

    <div class="footer">
        ⚡ Inventory Control Panel
    </div>

</div>

</body>
</html>