<%@page import="java.util.*"%>
<%@page import="com.pack1.ProductBean"%>
<%@page import="com.pack1.CustomerBean"%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
CustomerBean cb = (CustomerBean)session.getAttribute("cbean");
if (cb == null) {
    response.sendRedirect("CustomerLogin.html");
    return;
}
ArrayList<ProductBean> al = (ArrayList<ProductBean>)request.getAttribute("plist");
%>

<html>
<head>
<style>
body { font-family:'Segoe UI'; background:#eef2f3; }
.container { text-align:center; }
.card {
    display:inline-block;
    width:220px;
    margin:15px;
    padding:15px;
    border-radius:10px;
    background:white;
    box-shadow:0 5px 15px rgba(0,0,0,0.2);
}
.btn {
    background:#ff7b00; color:white;
    padding:8px; text-decoration:none;
    border-radius:15px;
}
</style>
</head>

<body>

<div class="container">
<h2>Hello <%= cb.getFname() %></h2>

<%
for(ProductBean pb : al){
%>
<div class="card">
<b><%= pb.getP_name() %></b><br>
<%= pb.getP_comp() %><br>
&#8377;<%= pb.getP_price() %><br>
Stock: <%= pb.getP_qty() %><br><br>

<a href="buy?pcode=<%= pb.getP_code() %>" class="btn">Buy</a>
</div>
<% } %>

<br><a href="logout">Logout</a>

</div>

</body>
</html>