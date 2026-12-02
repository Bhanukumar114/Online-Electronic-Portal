<%@page import="com.pack1.CustomerBean"%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
CustomerBean cb = (CustomerBean)session.getAttribute("cbean");
String msg = (String)request.getAttribute("msg");
%>

<html>
<head>
<style>
body {
    background: linear-gradient(135deg,#00b09b,#96c93d);
    font-family:'Segoe UI';
    color:white;
    text-align:center;
}
.card {
    margin-top:150px;
}
a {
    color:white;
    display:block;
    margin:10px;
}
</style>
</head>

<body>

<div class="card">
<h2>🎉 Order Success</h2>

<p>Hello <%= cb.getFname() %></p>
<p><%= msg %></p>

<a href="viewProducts">View More Products</a>
<a href="logout">Logout</a>
</div>

</body>
</html>