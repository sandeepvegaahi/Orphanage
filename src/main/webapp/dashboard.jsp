<%@ page import="java.sql.*,util.DBConnection,model.Admin" %>

<%
Admin admin = (Admin) session.getAttribute("admin");

if(admin == null){

    response.sendRedirect("index.jsp?msg=expired");
    return;
}

Connection con = null;

int totalEvents = 0;
int upcomingEvents = 0;
int ongoingEvents = 0;
int completedEvents = 0;

int totalDonations = 0;

double totalAmount = 0;

double remainingAmount = 0;

int pendingDonations = 0;

try{

    con = DBConnection.getConnection();

    /* TOTAL EVENTS */

    PreparedStatement ps1 =
    con.prepareStatement(
    "SELECT COUNT(*) FROM event"
    );

    ResultSet rs1 = ps1.executeQuery();

    if(rs1.next()){

        totalEvents = rs1.getInt(1);
    }

    rs1.close();
    ps1.close();

    /* UPCOMING EVENTS */

    PreparedStatement psUpcoming =
    con.prepareStatement(
    "SELECT COUNT(*) FROM event WHERE status='UPCOMING'"
    );

    ResultSet rsUpcoming =
    psUpcoming.executeQuery();

    if(rsUpcoming.next()){

        upcomingEvents =
        rsUpcoming.getInt(1);
    }

    rsUpcoming.close();
    psUpcoming.close();

    /* ONGOING EVENTS */

    PreparedStatement psOngoing =
    con.prepareStatement(
    "SELECT COUNT(*) FROM event WHERE status='ONGOING'"
    );

    ResultSet rsOngoing =
    psOngoing.executeQuery();

    if(rsOngoing.next()){

        ongoingEvents =
        rsOngoing.getInt(1);
    }

    rsOngoing.close();
    psOngoing.close();

    /* COMPLETED EVENTS */

    PreparedStatement psCompleted =
    con.prepareStatement(
    "SELECT COUNT(*) FROM event WHERE status='COMPLETED'"
    );

    ResultSet rsCompleted =
    psCompleted.executeQuery();

    if(rsCompleted.next()){

        completedEvents =
        rsCompleted.getInt(1);
    }

    rsCompleted.close();
    psCompleted.close();

    /* TOTAL DONATIONS */

    PreparedStatement ps2 =
    con.prepareStatement(
    "SELECT COUNT(*) FROM donations"
    );

    ResultSet rs2 =
    ps2.executeQuery();

    if(rs2.next()){

        totalDonations =
        rs2.getInt(1);
    }

    rs2.close();
    ps2.close();

    /* TOTAL MONEY DONATION */

    PreparedStatement ps3 =
    con.prepareStatement(
    "SELECT SUM(amount) FROM donations WHERE donation_type='MONEY' AND status='SUCCESS'"
    );

    ResultSet rs3 =
    ps3.executeQuery();

    if(rs3.next()){

        totalAmount =
        rs3.getDouble(1);

        if(rs3.wasNull()){

            totalAmount = 0;
        }
    }

    rs3.close();
    ps3.close();

    /* TOTAL REMAINING EVENT AMOUNT */

    PreparedStatement psRemaining =
    con.prepareStatement(
    "SELECT SUM(GREATEST(collected_amount-budget,0)) FROM event"
    );

    ResultSet rsRemaining =
    psRemaining.executeQuery();

    if(rsRemaining.next()){

        remainingAmount =
        rsRemaining.getDouble(1);

        if(rsRemaining.wasNull()){

            remainingAmount = 0;
        }
    }

    rsRemaining.close();
    psRemaining.close();

    /* PENDING DONATIONS */

    PreparedStatement psPending =
    con.prepareStatement(
    "SELECT COUNT(*) FROM donations WHERE status='PENDING'"
    );

    ResultSet rsPending =
    psPending.executeQuery();

    if(rsPending.next()){

        pendingDonations =
        rsPending.getInt(1);
    }

    rsPending.close();
    psPending.close();

}catch(Exception e){

    e.printStackTrace();
}
%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Admin Dashboard</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    font-family:'Poppins',sans-serif;
    background:linear-gradient(135deg,#74ebd5,#4a90e2);
    min-height:100vh;
}

.header{
    background:rgba(0,0,0,0.75);
    color:white;
    padding:18px;
    text-align:center;
    font-size:28px;
    font-weight:600;
    letter-spacing:1px;
    box-shadow:0 4px 12px rgba(0,0,0,0.2);
}

fieldset{
    width:95%;
    margin:30px auto;
    border:2px solid rgba(0,0,0,0.25);
    border-radius:22px;
    padding:25px;
    background:rgba(255,255,255,0.08);
    backdrop-filter:blur(8px);
}

legend{
    color:#111;
    font-size:28px;
    font-weight:700;
    padding:0 15px;
}

.container{
    width:100%;
    display:flex;
    justify-content:center;
    flex-wrap:wrap;
    gap:22px;
    margin-top:10px;
}

.card{
    width:23%;
    min-width:240px;
    background:#ffffff;
    padding:24px;
    border-radius:18px;
    text-align:center;
    transition:0.3s;
    box-shadow:0 8px 20px rgba(0,0,0,0.12);
}

.card:hover{
    transform:translateY(-6px);
    box-shadow:0 12px 24px rgba(0,0,0,0.18);
}

.card h2{
    margin-bottom:14px;
    color:#222;
    font-size:22px;
    font-weight:600;
}

.card p{
    font-size:38px;
    font-weight:bold;
    color:#1976d2;
    margin-bottom:8px;
}

.btn{
    display:inline-block;
    margin-top:12px;
    padding:10px 20px;
    color:white;
    text-decoration:none;
    border-radius:10px;
    font-size:14px;
    font-weight:500;
    transition:0.3s;
}

.add-btn{
    background:#27ae60;
}

.btn:hover{
    opacity:0.9;
    transform:scale(1.04);
}

.table-container{
    width:92%;
    margin:35px auto;
    background:white;
    padding:22px;
    border-radius:20px;
    box-shadow:0 8px 20px rgba(0,0,0,0.12);
    overflow:hidden;
}

.table-container h3{
    margin-bottom:18px;
    font-size:26px;
    color:#222;
    font-weight:600;
}

.table-scroll{
    max-height:450px;
    overflow-y:auto;
    overflow-x:auto;
    border-radius:12px;
}

table{
    width:100%;
    border-collapse:collapse;
}

th{
    background:#1976d2;
    color:white;
    padding:14px;
    text-align:center;
    font-size:15px;
    position:sticky;
    top:0;
}

td{
    padding:13px;
    border-bottom:1px solid #e5e5e5;
    text-align:center;
    font-size:14px;
}

tr:nth-child(even){
    background:#f7fbff;
}

tr:hover td{
    background:#eaf4ff;
}

.status-success{
    color:green;
    font-weight:bold;
}

.status-pending{
    color:orange;
    font-weight:bold;
}

@media(max-width:1200px){

    .card{
        width:45%;
    }
}

@media(max-width:768px){

    .card{
        width:100%;
    }

    table{
        display:block;
        overflow-x:auto;
    }

    legend{
        text-align:center;
        font-size:24px;
    }

    .header{
        font-size:24px;
    }
}

</style>

</head>

<body>

<%@ include file="navbar.jsp" %>

<div class="header">

Admin Dashboard

</div>

<!-- EVENTS -->

<fieldset>

<legend>EVENTS</legend>

<div class="container">

<div class="card">

<h2>Total Events</h2>

<p><%= totalEvents %></p>

</div>

<div class="card">

<h2>Upcoming Events</h2>

<p><%= upcomingEvents %></p>

</div>

<div class="card">

<h2>Ongoing Events</h2>

<p><%= ongoingEvents %></p>

</div>

<div class="card">

<h2>Completed Events</h2>

<p><%= completedEvents %></p>

</div>

</div>

</fieldset>

<!-- DONATIONS -->

<fieldset>

<legend>DONATIONS</legend>

<div class="container">

<div class="card">

<h2>Total Donations</h2>

<p><%= totalDonations %></p>

<a href="Donation.jsp"
class="btn add-btn">

View Donations

</a>

</div>

<div class="card">

<h2>Total Money Amount</h2>

<p>Rs:<%= totalAmount %></p>

<a href="Donation.jsp"
class="btn add-btn">

View Amount

</a>

</div>

<div class="card">

<h2>Remaining Amount</h2>

<p>Rs:<%= remainingAmount %></p>

<a href="Event.jsp"
class="btn add-btn">

View Events

</a>

</div>

<div class="card">

<h2>Pending Donations</h2>

<p><%= pendingDonations %></p>

<a href="Donation.jsp"
class="btn add-btn">

View Pending

</a>

</div>

</div>

</fieldset>

<!-- RECENT DONATIONS -->

<div class="table-container">

<h3>Recent Donations</h3>

<div class="table-scroll">

<table>

<thead>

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

</thead>

<tbody>

<%

try{

    PreparedStatement ps4 =
    con.prepareStatement(
    "SELECT * FROM donations ORDER BY created_at DESC LIMIT 10"
    );

    ResultSet rs4 =
    ps4.executeQuery();

    while(rs4.next()){

%>

<tr>

<td><%= rs4.getInt("donation_id") %></td>

<td><%= rs4.getInt("event_id") %></td>

<td><%= rs4.getInt("user_id") %></td>

<td><%= rs4.getString("donor_name") %></td>

<td><%= rs4.getString("mobile") %></td>

<td><%= rs4.getString("donation_type") %></td>

<td>

Rs:<%= rs4.getDouble("amount") %>

</td>

<td><%= rs4.getInt("quantity") %></td>

<td><%= rs4.getString("address") %></td>

<td>

<%

String status =
rs4.getString("status");

if(status != null &&
status.equalsIgnoreCase("SUCCESS")){

%>

<span class="status-success">

<%= status %>

</span>

<%

}else{

%>

<span class="status-pending">

<%= status %>

</span>

<%
}
%>

</td>

<td>

<%= rs4.getTimestamp("created_at") %>

</td>

</tr>

<%
    }

    rs4.close();
    ps4.close();

    if(con != null){

        con.close();
    }

}catch(Exception e){

    e.printStackTrace();
}
%>

</tbody>

</table>

</div>

</div>

</body>

</html>