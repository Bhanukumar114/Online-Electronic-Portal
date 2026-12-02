<%@page import="com.pack1.ProductBean"%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
ProductBean pb = (ProductBean)request.getAttribute("pbean");
%>

<html>
<head>
<style>
body { font-family:'Segoe UI'; background:#f0f2f5; text-align:center; }
.card {
    display:inline-block;
    margin-top:100px;
    padding:30px;
    border-radius:15px;
    background:white;
    box-shadow:0 5px 20px rgba(0,0,0,0.2);
}
input {
    padding:10px; margin:10px;
    border-radius:8px;
}
.btn {
    background:#00c6ff; color:white;
    padding:10px; border:none;
    border-radius:20px;
}
</style>
</head>

<body>

<div class="card">
<h2>Buy Product</h2>

<form action="buyProduct" method="post">
<input type="hidden" name="pcode" value="<%= pb.getP_code() %>">

Name: <%= pb.getP_name() %><br>
Price: ₹<%= pb.getP_price() %><br><br>

Quantity: <input type="text" name="reqqty"><br>

<input type="submit" value="Buy Now" class="btn">
</form>
</div>

</body>
</html>