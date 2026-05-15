<%@ page import="java.sql.*,util.DBConnection" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>

<head>

<title>Donations</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    font-family:'Segoe UI',sans-serif;
    background:linear-gradient(135deg,#74ebd5,#ACB6E5);
    min-height:100vh;
}

/* PAGE TITLE */

h2{
    text-align:center;
    padding:20px;
    color:white;
    font-size:30px;
}

/* CARD CONTAINER */

.container{
    width:95%;
    margin:auto;
    display:flex;
    flex-wrap:wrap;
    gap:20px;
    justify-content:center;
    padding-bottom:30px;
}

/* CARD */

.card{
    width:280px;
    background:white;
    border-radius:14px;
    padding:15px;
    box-shadow:0 5px 15px rgba(0,0,0,0.2);
    transition:0.3s;
}

.card:hover{
    transform:translateY(-5px);
}

/* ROWS */

.row{
    margin-bottom:10px;
    border-bottom:1px dashed #ccc;
    padding-bottom:6px;
    font-size:14px;
}

.label{
    font-weight:bold;
    color:#333;
}

/* STATUS */

.status{
    padding:4px 8px;
    border-radius:5px;
    font-size:12px;
    font-weight:bold;
}

.success{
    background:#d4edda;
    color:#155724;
}

.pending{
    background:#fff3cd;
    color:#856404;
}

.rejected{
    background:#f8d7da;
    color:#721c24;
}

/* BUTTONS */

.action-buttons{
    margin-top:12px;
}

.action-buttons form{
    display:flex;
    justify-content:center;
    gap:10px;
}

.approve-btn,
.reject-btn{
    border:none;
    padding:8px 14px;
    border-radius:6px;
    color:white;
    cursor:pointer;
    font-weight:bold;
    transition:0.3s;
}

.approve-btn{
    background:#28a745;
}

.approve-btn:hover{
    background:#218838;
}

.reject-btn{
    background:#dc3545;
}

.reject-btn:hover{
    background:#c82333;
}

.no-data{
    color:white;
    font-size:22px;
    margin-top:50px;
}

@media(max-width:768px){

    .card{
        width:100%;
    }
}

</style>

</head>

<body>

<!-- NAVBAR -->

<%@ include file="navbar.jsp" %>

<h2>Donation List</h2>

<div class="container">

<%

try{

Connection con = DBConnection.getConnection();

PreparedStatement ps =
con.prepareStatement(
"SELECT * FROM donations ORDER BY created_at DESC"
);

ResultSet rs = ps.executeQuery();

boolean found = false;

while(rs.next()){

found = true;

String donationType =
rs.getString("donation_type");

String status =
rs.getString("status");

%>

<div class="card">

    <div class="row">
        <span class="label">Donor :</span>
        <%= rs.getString("donor_name") %>
    </div>

    <div class="row">
        <span class="label">Donation ID :</span>
        <%= rs.getInt("donation_id") %>
    </div>

    <div class="row">
        <span class="label">Event ID :</span>
        <%= rs.getInt("event_id") %>
    </div>

    <div class="row">
        <span class="label">User ID :</span>
        <%= rs.getInt("user_id") %>
    </div>

    <div class="row">
        <span class="label">Mobile :</span>
        <%= rs.getString("mobile") %>
    </div>

    <div class="row">
        <span class="label">Donation Type :</span>
        <%= donationType %>
    </div>

    <% if(donationType.equalsIgnoreCase("MONEY")) { %>

        <div class="row">
            <span class="label">Amount :</span>
            ₹ <%= rs.getDouble("amount") %>
        </div>

        <div class="row">
            <span class="label">Payment Proof :</span>
            <%= rs.getString("payment_proof") %>
        </div>

    <% } else { %>

        <div class="row">
            <span class="label">Item Category :</span>
            <%= rs.getString("item_category") %>
        </div>

        <div class="row">
            <span class="label">Item Description :</span>
            <%= rs.getString("item_description") %>
        </div>

        <div class="row">
            <span class="label">Quantity :</span>
            <%= rs.getInt("quantity") %>
        </div>

        <div class="row">
            <span class="label">Address :</span>
            <%= rs.getString("address") %>
        </div>

    <% } %>

    <div class="row">

        <span class="label">Status :</span>

        <span class="status
        <%= status.equalsIgnoreCase("SUCCESS") ? "success" :
            status.equalsIgnoreCase("REJECT") ? "rejected" :
            "pending" %>">

            <%= status %>

        </span>

    </div>

    <!-- ACTION BUTTONS -->

    <div class="action-buttons">

        <form action="UpdateDonationStatusServlet"
              method="post">

            <input type="hidden"
                   name="donation_id"
                   value="<%= rs.getInt("donation_id") %>">

            <button type="submit"
                    name="status"
                    value="SUCCESS"
                    class="approve-btn">

                Approve

            </button>

            <button type="submit"
                    name="status"
                    value="REJECT"
                    class="reject-btn">

                Reject

            </button>

        </form>

    </div>

</div>

<%
}

if(!found){
%>

<div class="no-data">

    No Donations Found

</div>

<%
}

}catch(Exception e){

out.println("<div class='no-data'>");
out.println("Error : " + e.getMessage());
out.println("</div>");

e.printStackTrace();
}
%>

</div>

</body>

</html>