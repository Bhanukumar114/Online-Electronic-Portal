<%@page import="java.util.*"%>
<%@page import="com.pack1.ProductBean"%>
<%@page import="com.pack1.AdminBean"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%
    AdminBean abean = (AdminBean)session.getAttribute("abean");
    ArrayList<ProductBean> al = (ArrayList<ProductBean>)session.getAttribute("productList");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>View Products</title>

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', sans-serif;
    }

    body {
        background: #f4f6f9;
        padding: 20px;
    }

    .container {
        max-width: 1100px;
        margin: auto;
        background: white;
        border-radius: 12px;
        box-shadow: 0 5px 20px rgba(0,0,0,0.2);
        overflow: hidden;
    }

    .header {
        background: #2c3e50;
        color: white;
        padding: 20px;
        font-size: 22px;
        display: flex;
        justify-content: space-between;
    }

    .header a {
        color: white;
        text-decoration: none;
        background: #e74c3c;
        padding: 6px 12px;
        border-radius: 20px;
    }

    .content {
        padding: 20px;
    }

    .welcome {
        margin-bottom: 15px;
        font-size: 18px;
    }

    table {
        width: 100%;
        border-collapse: collapse;
    }

    th, td {
        padding: 12px;
        text-align: center;
        border-bottom: 1px solid #ddd;
    }

    th {
        background: #34495e;
        color: white;
    }

    tr:hover {
        background: #f1f1f1;
    }

    .btn {
        padding: 6px 12px;
        border-radius: 15px;
        text-decoration: none;
        color: white;
        font-size: 13px;
    }

    .edit {
        background: #3498db;
    }

    .delete {
        background: #e74c3c;
    }

    .empty {
        text-align: center;
        padding: 30px;
        font-size: 18px;
        color: #888;
    }

</style>

</head>

<body>

<div class="container">

    <div class="header">
        📦 Product Inventory
        <a href="logout">Logout</a>
    </div>

    <div class="content">

        <div class="welcome">
            Welcome <b>Mr. <%= abean.getA_fname() %></b>
        </div>

        <% if(al == null || al.size() == 0){ %>
            <div class="empty">
                🚫 No products available in inventory
            </div>
        <% } else { %>

        <table>
            <tr>
                <th>Code</th>
                <th>Name</th>
                <th>Company</th>
                <th>Price (₹)</th>
                <th>Quantity</th>
                <th>Actions</th>
            </tr>

            <%
                for(ProductBean pb : al){
            %>
            <tr>
                <td><%= pb.getP_code() %></td>
                <td><%= pb.getP_name() %></td>
                <td><%= pb.getP_comp() %></td>
                <td><%= pb.getP_price() %></td>
                <td><%= pb.getP_qty() %></td>
                <td>
                    <a href="edit?pcode=<%= pb.getP_code() %>" class="btn edit">Edit</a>
                    <a href="delete?pcode=<%= pb.getP_code() %>" class="btn delete"
                       onclick="return confirm('Are you sure you want to delete?');">
                       Delete
                    </a>
                </td>
            </tr>
            <% } %>

        </table>

        <% } %>

    </div>

</div>

</body>
</html>