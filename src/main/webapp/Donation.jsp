<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
<title>Donations</title>

<style>
body {
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #74ebd5, #ACB6E5);
    margin: 0;
}

/* Title */
h2 {
    text-align: center;
    padding: 15px;
    color: #fff;
}

/* Container */
.container {
    width: 92%;
    margin: auto;
    display: flex;
    flex-wrap: wrap;
    gap: 25px;
    justify-content: center;
}

/* Card */
.card {
    width: 280px;
    background: rgba(255,255,255,0.9);
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.2);
    padding: 18px;
    transition: 0.3s;
}

.card:hover {
    transform: translateY(-8px);
}

.card h3 {
    margin-bottom: 10px;
    color: #2c3e50;
}

.row {
    margin-bottom: 10px;
    padding: 6px 0;
    border-bottom: 1px dashed #ddd;
}

.row:last-child {
    border-bottom: none;
}

.label {
    font-weight: bold;
}

.status {
    font-weight: bold;
    padding: 5px 10px;
    border-radius: 6px;
}

.verified {
    background-color: #d4edda;
    color: #155724;
}

.pending {
    background-color: #fff3cd;
    color: #856404;
}
</style>

</head>

<body>

<!-- ✅ NAVBAR ADDED HERE -->
<%@ include file="navbar.jsp" %>

<h2>Donation List</h2>

<div class="container">

<%
for(int i = 1; i <= 10; i++) {

    String type = (i % 2 == 0) ? "MONEY" : "ITEM";
    String status = (i % 3 == 0) ? "VERIFIED" : "PENDING";
%>

<div class="card">

    <h3>Donor <%= i %></h3>

    <div class="row">
        <span class="label">Mobile:</span>
        98765432<%= i %>
    </div>

    <div class="row">
        <span class="label">Type:</span>
        <%= type %>
    </div>

    <% if(type.equals("MONEY")) { %>
        <div class="row">
            <span class="label">Amount:</span>
            ₹ <%= (i * 1000) %>
        </div>
    <% } else { %>
        <div class="row">
            <span class="label">Item:</span>
            Clothes
        </div>

        <div class="row">
            <span class="label">Quantity:</span>
            <%= i %>
        </div>
    <% } %>

    <div class="row">
        <span class="label">Address:</span>
        Hyderabad
    </div>

    <div class="row">
        <span class="label">Status:</span>
        <span class="status <%= status.equals("VERIFIED") ? "verified" : "pending" %>">
            <%= status %>
        </span>
    </div>

</div>

<%
}
%>

</div>

</body>
</html>