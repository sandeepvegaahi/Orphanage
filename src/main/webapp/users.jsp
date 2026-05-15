<%@ page import="java.sql.*,util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Users Dashboard</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    font-family:'Segoe UI',sans-serif;
    background:linear-gradient(120deg,#74ebd5,#9face6);
    min-height:100vh;
}

.container{
    width:90%;
    margin:auto;
    padding:22px 15px;
}

.top-cards{
    display:flex;
    gap:18px;
    flex-wrap:wrap;
    margin-bottom:22px;
}

.card{
    flex:1;
    min-width:220px;
    background:#eef3f7;
    border-radius:14px;
    padding:22px 18px;
    text-align:center;
    box-shadow:0 5px 14px rgba(0,0,0,0.12);
    transition:0.3s;
}

.card:hover{
    transform:translateY(-4px);
}

.card h2{
    color:#000;
    margin-bottom:10px;
    font-size:20px;
    font-weight:700;
}

.card h1{
    color:#2b7dbd;
    font-size:34px;
    margin-bottom:16px;
}

.view-btn{
    display:inline-block;
    padding:10px 22px;
    background:#27ae60;
    color:white;
    text-decoration:none;
    border-radius:7px;
    font-size:14px;
    transition:0.3s;
    font-weight:500;
}

.view-btn:hover{
    background:#1f8c4d;
    transform:scale(1.04);
}

.section{
    background:#f4f4f4;
    border-radius:14px;
    padding:18px;
    margin-bottom:22px;
    box-shadow:0 5px 14px rgba(0,0,0,0.10);
    overflow:hidden;
}

.section h2{
    color:#111;
    font-size:24px;
    margin-bottom:18px;
    font-weight:700;
    text-align:center;
}

.search-container{
    display:flex;
    justify-content:center;
    align-items:center;
    margin-bottom:18px;
}

.search-box{
    padding:11px 15px;
    width:520px;
    border:none;
    border-radius:8px;
    font-size:14px;
    outline:none;
    border:1px solid #bbb;
    transition:0.3s;
}

.search-box:focus{
    border-color:#2f80b9;
    box-shadow:0 0 8px rgba(47,128,185,0.3);
}

/* INTERNAL SCROLLER */

.table-scroll{
    max-height:420px;
    overflow-y:auto;
    overflow-x:auto;
    border-radius:10px;
}

/* CUSTOM SCROLLBAR */

.table-scroll::-webkit-scrollbar{
    width:10px;
    height:10px;
}

.table-scroll::-webkit-scrollbar-thumb{
    background:#2f80b9;
    border-radius:10px;
}

.table-scroll::-webkit-scrollbar-track{
    background:#dcdcdc;
    border-radius:10px;
}

table{
    width:100%;
    border-collapse:collapse;
    margin-top:12px;
}

table th{
    background:#2f80b9;
    color:white;
    padding:11px;
    font-size:14px;
    border:1px solid #ddd;
    position:sticky;
    top:0;
    z-index:1;
}

table td{
    background:white;
    padding:11px;
    border:1px solid #ddd;
    font-size:14px;
    text-align:center;
}

table tr:hover td{
    background:#eef7ff;
}

.money{
    color:green;
    font-weight:bold;
}

.item{
    color:#ff9800;
    font-weight:bold;
}

.success{
    color:green;
    font-weight:bold;
}

.pending{
    color:orange;
    font-weight:bold;
}

.rejected{
    color:red;
    font-weight:bold;
}

@media(max-width:768px){

    .top-cards{
        flex-direction:column;
    }

    table{
        display:block;
        overflow-x:auto;
    }

    .search-box{
        width:100%;
    }

    .section h2{
        font-size:20px;
    }
}

</style>

</head>

<body>

<%@ include file="navbar.jsp" %>

<div class="container">

<%

try{

Connection con = DBConnection.getConnection();

/* REGISTERED USERS */

int totalUsers = 0;

PreparedStatement ps1 =
con.prepareStatement(
"SELECT COUNT(*) FROM user"
);

ResultSet rs1 = ps1.executeQuery();

if(rs1.next()){
    totalUsers = rs1.getInt(1);
}

/* TOTAL DONORS */

int totalDonors = 0;

PreparedStatement donorPs =
con.prepareStatement(
"SELECT COUNT(DISTINCT donor_name) FROM donations"
);

ResultSet donorRs = donorPs.executeQuery();

if(donorRs.next()){
    totalDonors = donorRs.getInt(1);
}

/* TOTAL MONEY AMOUNT */

double totalAmount = 0;

PreparedStatement amountPs =
con.prepareStatement(
"SELECT SUM(amount) FROM donations WHERE donation_type='MONEY'"
);

ResultSet amountRs = amountPs.executeQuery();

if(amountRs.next()){

    totalAmount = amountRs.getDouble(1);

    if(amountRs.wasNull()){
        totalAmount = 0;
    }
}

%>

<!-- TOP CARDS -->

<div class="top-cards">

    <div class="card">

        <h2>Registered Users</h2>

        <h1><%= totalUsers %></h1>

        <a href="#registeredUsers"
           class="view-btn">
           View Users
        </a>

    </div>

    <div class="card">

        <h2>Total Donors</h2>

        <h1><%= totalDonors %></h1>

        <a href="#recentDonors"
           class="view-btn">
           View Donors
        </a>

    </div>

    <div class="card">

        <h2>Total Amount</h2>

        <h1>Rs:<%= totalAmount %></h1>

        <a href="#donationHistory"
           class="view-btn">
           View Amount
        </a>

    </div>

</div>

<!-- REGISTERED USERS -->

<div class="section" id="registeredUsers">

<h2>Registered Users</h2>

<div class="search-container">

<input type="text"
       id="searchInput"
       class="search-box"
       placeholder="Search users..."
       onkeyup="searchUsers()">

</div>

<div class="table-scroll">

<table id="usersTable">

<tr>
    <th>User ID</th>
    <th>Name</th>
    <th>Email</th>
    <th>Mobile</th>
</tr>

<%

PreparedStatement usersPs =
con.prepareStatement(
"SELECT * FROM user ORDER BY user_id DESC"
);

ResultSet usersRs = usersPs.executeQuery();

while(usersRs.next()){

%>

<tr>

    <td><%= usersRs.getInt("user_id") %></td>

    <td><%= usersRs.getString("name") %></td>

    <td><%= usersRs.getString("email") %></td>

    <td><%= usersRs.getString("mobile") %></td>

</tr>

<%
}
%>

</table>

</div>

</div>

<!-- TOP DONORS -->

<div class="section" id="recentDonors">

<h2>Top Donors</h2>

<div class="table-scroll">

<table>

<tr>
    <th>Donation ID</th>
    <th>Donor Name</th>
    <th>Mobile</th>
    <th>Amount</th>
    <th>Donation Type</th>
    <th>Status</th>
</tr>

<%

PreparedStatement topDonorPs =
con.prepareStatement(
"SELECT * FROM donations ORDER BY amount DESC LIMIT 10"
);

ResultSet topDonorRs = topDonorPs.executeQuery();

while(topDonorRs.next()){

%>

<tr>

    <td><%= topDonorRs.getInt("donation_id") %></td>

    <td><%= topDonorRs.getString("donor_name") %></td>

    <td><%= topDonorRs.getString("mobile") %></td>

    <td class="money">
        Rs:<%= topDonorRs.getDouble("amount") %>
    </td>

    <td>
        <%= topDonorRs.getString("donation_type") %>
    </td>

    <td>

    <%
    String donorStatus = topDonorRs.getString("status");

    if(donorStatus.equalsIgnoreCase("SUCCESS")){
    %>

        <span class="success">
            <%= donorStatus %>
        </span>

    <%
    } else if(donorStatus.equalsIgnoreCase("REJECT")){
    %>

        <span class="rejected">
            <%= donorStatus %>
        </span>

    <%
    } else {
    %>

        <span class="pending">
            <%= donorStatus %>
        </span>

    <%
    }
    %>

    </td>

</tr>

<%
}
%>

</table>

</div>

</div>

<!-- DONATION HISTORY -->

<div class="section" id="donationHistory">

<h2>Donation History</h2>

<div class="table-scroll">

<table>

<tr>
    <th>Donation ID</th>
    <th>Event ID</th>
    <th>User ID</th>
    <th>Donor Name</th>
    <th>Mobile</th>
    <th>Donation Type</th>
    <th>Amount</th>
    <th>Quantity</th>
    <th>Address</th>
    <th>Status</th>
    <th>Date</th>
</tr>

<%

PreparedStatement historyPs =
con.prepareStatement(
"SELECT * FROM donations ORDER BY created_at DESC"
);

ResultSet historyRs = historyPs.executeQuery();

while(historyRs.next()){

%>

<tr>

    <td><%= historyRs.getInt("donation_id") %></td>

    <td><%= historyRs.getInt("event_id") %></td>

    <td><%= historyRs.getInt("user_id") %></td>

    <td><%= historyRs.getString("donor_name") %></td>

    <td><%= historyRs.getString("mobile") %></td>

    <td>

        <%
        String type = historyRs.getString("donation_type");

        if(type.equalsIgnoreCase("MONEY")){
        %>

        <span class="money">
            <%= type %>
        </span>

        <%
        } else {
        %>

        <span class="item">
            <%= type %>
        </span>

        <%
        }
        %>

    </td>

    <td>
        Rs:<%= historyRs.getDouble("amount") %>
    </td>

    <td>
        <%= historyRs.getInt("quantity") %>
    </td>

    <td>
        <%= historyRs.getString("address") %>
    </td>

    <td>

        <%
        String status = historyRs.getString("status");

        if(status.equalsIgnoreCase("SUCCESS")){
        %>

        <span class="success">
            <%= status %>
        </span>

        <%
        } else if(status.equalsIgnoreCase("REJECT")){
        %>

        <span class="rejected">
            <%= status %>
        </span>

        <%
        } else {
        %>

        <span class="pending">
            <%= status %>
        </span>

        <%
        }
        %>

    </td>

    <td>
        <%= historyRs.getTimestamp("created_at") %>
    </td>

</tr>

<%
}
%>

</table>

</div>

</div>

<%

}catch(Exception e){

out.println("<h3 style='color:red;text-align:center;'>");
out.println("ERROR : " + e.getMessage());
out.println("</h3>");

e.printStackTrace();
}

%>

</div>

<script>

function searchUsers() {

    let input =
    document.getElementById("searchInput").value.toLowerCase();

    let table =
    document.getElementById("usersTable");

    let tr = table.getElementsByTagName("tr");

    for(let i = 1; i < tr.length; i++) {

        let td = tr[i].getElementsByTagName("td");

        let found = false;

        for(let j = 0; j < td.length; j++) {

            if(td[j]) {

                let text =
                td[j].textContent || td[j].innerText;

                if(text.toLowerCase().indexOf(input) > -1) {

                    found = true;
                }
            }
        }

        tr[i].style.display = found ? "" : "none";
    }
}

</script>

</body>
</html>