<%@ page language="java" contentType="text/html; charset=UTF-8" %>

<%
String savedUser = "";
Cookie[] cookies = request.getCookies();

if (cookies != null) {
    for (Cookie c : cookies) {
        if ("username".equals(c.getName())) {
            savedUser = c.getValue();
        }
    }
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login</title>

<style>

/* Background */
body {
    margin: 0;
    font-family: 'Segoe UI', sans-serif;
    height: 100vh;
    background: linear-gradient(135deg, #667eea, #764ba2);
    display: flex;
    justify-content: center;
    align-items: center;
}

/* Glass Container */
.container {
    width: 350px;
    padding: 30px;
    border-radius: 15px;
    background: rgba(255, 255, 255, 0.15);
    backdrop-filter: blur(10px);
    box-shadow: 0 8px 32px rgba(0,0,0,0.2);
    text-align: center;
    color: white;
    animation: fadeIn 0.6s ease-in-out;
}

/* Animation */
@keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px);}
    to { opacity: 1; transform: translateY(0);}
}

/* Title */
h2 {
    margin-bottom: 20px;
}

/* Input Fields */
.input-group {
    position: relative;
    margin: 15px 0;
}

.input-group input {
    width: 100%;
    padding: 12px;
    border-radius: 8px;
    border: none;
    outline: none;
    font-size: 14px;
}

/* Button */
input[type="submit"] {
    width: 100%;
    padding: 12px;
    background: #27ae60;
    border: none;
    color: white;
    font-size: 16px;
    border-radius: 8px;
    cursor: pointer;
    transition: 0.3s;
}

input[type="submit"]:hover {
    background: #1e8449;
}

/* Checkbox */
.checkbox {
    margin: 10px 0;
    font-size: 14px;
}

/* Messages */
.error {
    color: #ff4d4d;
    margin-top: 10px;
}

.success {
    color: #2ecc71;
    margin-top: 10px;
}

/* Footer */
.footer {
    margin-top: 15px;
    font-size: 12px;
    opacity: 0.8;
}

</style>

</head>
<body>

<div class="container">

<h2>Admin Login</h2>

<form action="admin" method="post">
    <input type="hidden" name="action" value="login">

    <div class="input-group">
        <input type="text" name="username" placeholder="Username"
               value="<%= savedUser %>" required>
    </div>

    <div class="input-group">
        <input type="password" name="password" placeholder="Password" required>
    </div>

    <div class="checkbox">
        <input type="checkbox" name="remember"
        <%= !savedUser.isEmpty() ? "checked" : "" %> > Remember Me
    </div>

    <input type="submit" value="Login">
</form>

<%
String error = (String) request.getAttribute("error");
if (error != null) {
%>
    <div class="error"><%= error %></div>
<%
}

String msg = request.getParameter("msg");
if ("expired".equals(msg)) {
%>
    <div class="error">Session expired. Please login again.</div>
<%
}
if ("logout".equals(msg)) {
%>
    <div class="success">Logged out successfully.</div>
<%
}
%>

<div class="footer">
    © 2026 Orphanage Donation System
</div>

</div>

</body>
</html>