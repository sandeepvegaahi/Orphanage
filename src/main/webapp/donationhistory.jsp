<%@ page language="java" contentType="text/html; charset=UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<title>Donation History</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    font-family:'Segoe UI', Arial;
    background:#eef2f7;
}

.container{
    width:98%;
    margin:auto;
    padding:30px 0;
}

.heading{
    text-align:center;
    margin-bottom:25px;
}

.heading h1{
    color:#2563eb;
    font-size:38px;
}

.back-btn{
    display:inline-block;
    margin-bottom:20px;
    padding:12px 22px;
    background:#10b981;
    color:white;
    text-decoration:none;
    border-radius:10px;
    font-weight:bold;
}

.table-box{
    background:white;
    padding:20px;
    border-radius:15px;
    box-shadow:0 5px 15px rgba(0,0,0,0.08);
    overflow-x:auto;
}

table{
    width:100%;
    border-collapse:collapse;
}

table th{
    background:#2563eb;
    color:white;
    padding:14px;
    font-size:15px;
}

table td{
    padding:12px;
    text-align:center;
    border-bottom:1px solid #ddd;
    font-size:14px;
}

table tr:hover{
    background:#f9fafb;
}

.status-success{
    color:green;
    font-weight:bold;
}

.status-pending{
    color:orange;
    font-weight:bold;
}

</style>

</head>

<body>

<jsp:include page="unavbar.jsp"/>

<div class="container">

    <a href="udashboard.jsp" class="back-btn">
        ← Back
    </a>

    <div class="heading">

        <h1>Donation History</h1>

    </div>

    <div class="table-box">

        <table>

            <tr>

                <th>ID</th>
                <th>Event ID</th>
                <th>User ID</th>
                <th>Donor Name</th>
                <th>Mobile</th>
                <th>Donation Type</th>
                <th>Amount</th>
                <th>Item Category</th>
                <th>Item Description</th>
                <th>Quantity</th>
                <th>Address</th>
                <th>Payment Proof</th>
                <th>Status</th>
                <th>Created At</th>

            </tr>

<%

try{

    Connection con = DBConnection.getConnection();

    String query = "SELECT * FROM donations ORDER BY donation_id DESC";

    PreparedStatement ps = con.prepareStatement(query);

    ResultSet rs = ps.executeQuery();

    while(rs.next()){

        String status = rs.getString("status");

%>

            <tr>

                <td>
                    <%= rs.getInt("donation_id") %>
                </td>

                <td>
                    <%= rs.getInt("event_id") %>
                </td>

                <td>
                    <%= rs.getInt("user_id") %>
                </td>

                <td>
                    <%= rs.getString("donor_name") %>
                </td>

                <td>
                    <%= rs.getString("mobile") %>
                </td>

                <td>
                    <%= rs.getString("donation_type") %>
                </td>

                <td>
                    ₹ <%= rs.getDouble("amount") %>
                </td>

                <td>
                    <%= rs.getString("item_category") %>
                </td>

                <td>
                    <%= rs.getString("item_description") %>
                </td>

                <td>
                    <%= rs.getInt("quantity") %>
                </td>

                <td>
                    <%= rs.getString("address") %>
                </td>

                <td>
                    <%= rs.getString("payment_proof") %>
                </td>

                <td>

                    <% if("SUCCESS".equalsIgnoreCase(status)){ %>

                        <span class="status-success">
                            <%= status %>
                        </span>

                    <% } else { %>

                        <span class="status-pending">
                            <%= status %>
                        </span>

                    <% } %>

                </td>

                <td>
                    <%= rs.getString("created_at") %>
                </td>

            </tr>

<%

    }

}catch(Exception e){

    out.println(e);

}

%>

        </table>

    </div>

</div>

</body>
</html>