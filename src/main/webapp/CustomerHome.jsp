<%@page import="com.pack1.CustomerBean"%>
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%
CustomerBean cb = (CustomerBean)session.getAttribute("cbean");
String msg = (String)request.getAttribute("msg");
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Customer Home</title>

<style>
body {
    font-family: 'Segoe UI';
    background: linear-gradient(135deg,#1e3c72,#2a5298);
    text-align: center;
    color: white;
}

.card {
    margin-top: 120px;
    display: inline-block;
    padding: 40px;
    border-radius: 15px;
    background: rgba(255,255,255,0.1);
    backdrop-filter: blur(10px);
    box-shadow: 0 5px 25px rgba(0,0,0,0.4);
}

h2 {
    margin-bottom: 20px;
}

.msg {
    margin-top: 15px;
    background: rgba(0,255,150,0.2);
    padding: 10px;
    border-radius: 10px;
    font-weight: bold;
}

a {
    display: block;
    margin: 12px;
    text-decoration: none;
    padding: 10px;
    background: #00c6ff;
    color: white;
    border-radius: 20px;
    transition: 0.3s;
}

a:hover {
    transform: scale(1.05);
    background: #00a2d3;
}
</style>

</head>

<body>

<div class="card">

<%
if(cb != null){
%>
    <h2>👋 Welcome <%= cb.getFname() %></h2>
<%
} else {
%>
    <h2>👋 Welcome New Customer</h2>
<%
}
%>

<a href="viewProducts">📦 View Products</a>
<a href="logout">🚪 Logout</a>

<%
if(msg != null){
%>
    <div class="msg">
        ✅ <%= msg %>
    </div>
<%
}
%>

</div>

</body>
</html>