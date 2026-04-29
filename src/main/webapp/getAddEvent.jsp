<%@ page import="java.sql.*,util.DBConnection" %>

<html>
<head>
<title>Event List</title>

<style>
* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(120deg, #74ebd5, #9face6);
}

/* Container */
.container {
    width: 95%;
    margin: auto;
    padding: 20px;
}

/* Header */
.header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 20px;
}

.header h2 {
    color: white;
}

/* Add Button */
.add-btn {
    background: #2ecc71;
    color: white;
    padding: 10px 18px;
    text-decoration: none;
    border-radius: 8px;
    font-weight: bold;
    transition: 0.3s;
}

.add-btn:hover {
    background: #27ae60;
}

/* Card Grid */
.card-grid {
    display: flex;
    flex-wrap: wrap;
    gap: 20px;
}

/* Card */
.card {
    width: 300px;
    background: rgba(255,255,255,0.9);
    backdrop-filter: blur(10px);
    padding: 18px;
    border-radius: 15px;
    box-shadow: 0 8px 20px rgba(0,0,0,0.2);
    transition: transform 0.3s, box-shadow 0.3s;
}

.card:hover {
    transform: translateY(-8px);
    box-shadow: 0 12px 25px rgba(0,0,0,0.3);
}

/* Title */
.card h3 {
    color: #2c3e50;
    margin-bottom: 8px;
}

/* Text */
.card p {
    font-size: 14px;
    margin: 4px 0;
}

/* Status Badge */
.badge {
    padding: 3px 10px;
    border-radius: 12px;
    color: white;
    font-size: 12px;
}

.upcoming { background: #3498db; }
.ongoing { background: #f39c12; }
.completed { background: #2ecc71; }

/* QR Image */
.card img {
    display: block;
    margin: 10px auto;
    width: 80px;
    height: 80px;
    border-radius: 5px;
}

/* Buttons */
.actions {
    text-align: center;
    margin-top: 10px;
}

.btn-update {
    background: #2980b9;
    color: white;
    padding: 6px 12px;
    text-decoration: none;
    border-radius: 6px;
    margin-right: 5px;
    transition: 0.3s;
}

.btn-update:hover {
    background: #1f6391;
}

.btn-delete {
    background: #e74c3c;
    color: white;
    padding: 6px 12px;
    text-decoration: none;
    border-radius: 6px;
    transition: 0.3s;
}

.btn-delete:hover {
    background: #c0392b;
}

/* Responsive */
@media (max-width: 768px) {
    .card {
        width: 100%;
    }
}
</style>

</head>

<body>
<%@ include file="navbar.jsp" %>

<div class="container">

<div class="header">
    <h2>Event Dashboard</h2>
    <a class="add-btn" href="AddEvent.jsp">+ Add Event</a>
</div>

<div class="card-grid">

<%
try {
    Connection con = DBConnection.getConnection();
    PreparedStatement ps = con.prepareStatement("SELECT * FROM event");
    ResultSet rs = ps.executeQuery();

    while (rs.next()) {

        String status = rs.getString("status");
        String statusClass = "";

        if ("UPCOMING".equals(status)) statusClass = "upcoming";
        else if ("ONGOING".equals(status)) statusClass = "ongoing";
        else if ("COMPLETED".equals(status)) statusClass = "completed";
%>

<div class="card">

    <h3><%= rs.getString("event_name") %></h3>

    <p><b>ID:</b> <%= rs.getInt("event_id") %></p>
    <p><b>Description:</b> <%= rs.getString("description") %></p>
    <p><b>Budget:</b>Rs:<%= rs.getDouble("budget") %></p>
    <p><b>Collected:</b>Rs:<%= rs.getDouble("collected_amount") %></p>
    <p><b>Date:</b> <%= rs.getString("event_date") %></p>
    <p><b>Location:</b> <%= rs.getString("location") %></p>

    <p>
        <b>Status:</b>
        <span class="badge <%= statusClass %>"><%= status %></span>
    </p>

    <p><b>Active:</b> <%= rs.getBoolean("is_active") %></p>

    <img src="<%= rs.getString("qr_code_path") %>">

    <div class="actions">
        <a class="btn-update" href="UpdateEvent.jsp?id=<%= rs.getInt("event_id") %>">Update</a>

        <a class="btn-delete"
           href="DeleteEvent?id=<%= rs.getInt("event_id") %>"
           onclick="return confirm('Delete this event?');">
           Delete
        </a>
    </div>

</div>

<%
    }
} catch(Exception e) {
    e.printStackTrace();
}
%>

</div>

</div>

</body>
</html>