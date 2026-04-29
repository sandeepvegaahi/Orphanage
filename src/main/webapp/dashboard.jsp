<%@ page import="java.sql.*,util.DBConnection,model.Admin" %>

<%
Admin admin = (Admin) session.getAttribute("admin");
if (admin == null) {
    response.sendRedirect("index.jsp?msg=expired");
    return;
}

Connection con = DBConnection.getConnection();

int totalEvents = 0;
int totalDonations = 0;
double totalAmount = 0;

try {

    PreparedStatement ps1 = con.prepareStatement("SELECT COUNT(*) FROM event");
    ResultSet rs1 = ps1.executeQuery();
    if (rs1.next()) totalEvents = rs1.getInt(1);

    PreparedStatement ps2 = con.prepareStatement("SELECT COUNT(*) FROM donation");
    ResultSet rs2 = ps2.executeQuery();
    if (rs2.next()) totalDonations = rs2.getInt(1);

    PreparedStatement ps3 = con.prepareStatement(
        "SELECT SUM(collected_amount) FROM event"
    );
    ResultSet rs3 = ps3.executeQuery();
    if (rs3.next()) {
        totalAmount = rs3.getDouble(1);
        if (rs3.wasNull()) totalAmount = 0;
    }

} catch(Exception e) {
    e.printStackTrace();
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>

<style>
* { margin: 0; padding: 0; box-sizing: border-box; }
body { font-family: 'Segoe UI', sans-serif; background: linear-gradient(120deg, #89f7fe, #66a6ff); }

.header { background: rgba(0,0,0,0.7); color: white; padding: 20px; text-align: center; font-size: 22px; }

.logout { text-align: right; margin: 15px 30px; }
.logout input { padding: 8px 15px; border: none; background: #ff4d4d; color: white; border-radius: 6px; cursor: pointer; }

.container { display: flex; justify-content: space-around; flex-wrap: wrap; margin: 20px; }

.card { width: 28%; background: rgba(255,255,255,0.85); padding: 25px; margin: 10px; border-radius: 15px; text-align: center; }

.card h2 { margin-bottom: 10px; }
.card p { font-size: 26px; font-weight: bold; color: #2980b9; }

.btn { display: inline-block; margin-top: 12px; padding: 8px 18px; color: white; text-decoration: none; border-radius: 6px; }

.view-btn { background: #2c3e50; }
.add-btn { background: #27ae60; }

.table-container { width: 90%; margin: 30px auto; background: white; padding: 20px; border-radius: 15px; }

table { width: 100%; border-collapse: collapse; }
th { background: #2980b9; color: white; padding: 12px; }
td { padding: 12px; border-bottom: 1px solid #ddd; }
</style>

</head>

<body>

<!-- ✅ NAVBAR ADDED HERE -->
<%@ include file="navbar.jsp" %>

<div class="header">Admin Dashboard</div>



<!-- Cards -->
<div class="container">

    <div class="card">
        <h2>Total Events</h2>
        <p><%= totalEvents %></p>
        <a href="getAddEvent.jsp" class="btn view-btn">View Events</a>
    </div>

    <div class="card">
        <h2>Total Donations</h2>
        <p>6</p>
        <a href="Donation.jsp" class="btn add-btn">Add Donation</a>
    </div>

    <div class="card">
        <h2>Total Amount</h2>
        <p>Rs:<%= totalAmount %></p>
    </div>

</div>

<!-- Recent Donations -->
<div class="table-container">
<h3>Recent Donations</h3>

<table border="1" cellpadding="10">
<tr>
    <th>ID</th>
    <th>Donor Name</th>
    <th>Event Name</th>
    <th>Amount</th>
    <th>Date</th>
</tr>

<tr>
    <td>1</td>
    <td>Ravi Kumar</td>
    <td>Food Donation Drive</td>
    <td>Rs:1000</td>
    <td>2026-05-01</td>
</tr>

<tr>
    <td>2</td>
    <td>Anjali Sharma</td>
    <td>Clothes Donation</td>
    <td>Rs:1500</td>
    <td>2026-05-02</td>
</tr>

<tr>
    <td>3</td>
    <td>Rahul Reddy</td>
    <td>Blood Donation Camp</td>
    <td>Rs:500</td>
    <td>2026-05-03</td>
</tr>

<tr>
    <td>4</td>
    <td>Sneha Gupta</td>
    <td>Education Support</td>
    <td>Rs:2000</td>
    <td>2026-05-04</td>
</tr>

<tr>
    <td>5</td>
    <td>Arjun Verma</td>
    <td>Health Camp</td>
    <td>Rs:1200</td>
    <td>2026-05-05</td>
</tr>

<tr>
    <td>6</td>
    <td>Pooja Singh</td>
    <td>Tree Plantation</td>
    <td>Rs:800</td>
    <td>2026-05-06</td>
</tr>

</table>



<%
try {
    PreparedStatement ps4 = con.prepareStatement(
        "SELECT * FROM donation ORDER BY created_at DESC LIMIT 5"
    );
    ResultSet rs4 = ps4.executeQuery();

    while (rs4.next()) {
%>

<tr>
    <td><%= rs4.getInt("donation_id") %></td>
    <td><%= rs4.getString("donor_name") %></td>
    <td>₹ <%= rs4.getDouble("amount") %></td>
    <td><%= rs4.getTimestamp("created_at") %></td>
</tr>

<%
    }
} catch(Exception e) {
    e.printStackTrace();
}
%>

</table>
</div>

</body>
</html>