<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Profile</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    font-family:'Segoe UI';
    background:#eef2f7;
}

.navbar{
    width:100%;
    padding:15px 35px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    background:linear-gradient(90deg,#0f172a,#1e293b,#334155);
    border-bottom:3px solid #38bdf8;
}

.logo-section{
    display:flex;
    align-items:center;
    gap:15px;
}

.logo-section img{
    width:55px;
    height:55px;
    border-radius:50%;
    border:3px solid white;
}

.logo-section h2{
    color:white;
    font-size:28px;
}

.menu-links{
    display:flex;
    gap:18px;
}

.menu-links a{
    text-decoration:none;
    color:white;
    padding:12px 22px;
    border-radius:12px;
    font-weight:bold;
}

.home-btn{ background:#2563eb; }
.event-btn{ background:#7c3aed; }
.profile-btn{ background:#0ea5e9; }
.logout-btn{ background:#ef4444; }

.container{
    width:90%;
    margin:30px auto;
}

.profile-card{
    background:white;
    padding:30px;
    border-radius:20px;
    box-shadow:0 5px 18px rgba(0,0,0,0.1);
    margin-bottom:30px;
}

.profile-card h1{
    color:#2563eb;
    margin-bottom:20px;
}

.button-section{
    display:flex;
    gap:15px;
    margin-top:15px;
}

.btn{
    padding:10px 18px;
    text-decoration:none;
    color:white;
    border-radius:10px;
    font-weight:bold;
}

.edit-btn{ background:#2563eb; }
.password-btn{ background:#7c3aed; }
.summary-btn{ background:#16a34a; }

.event-box{
    background:#fff;
    padding:20px;
    margin:15px 0;
    border-radius:12px;
    box-shadow:0 3px 10px rgba(0,0,0,0.1);
}
</style>
</head>

<body>

<!-- NAVBAR -->
<div class="navbar">

    <div class="logo-section">
        <img src="images/orphanage.jpg">
        <h2>Orphanage</h2>
    </div>

    <div class="menu-links">
        <a href="index.jsp" class="home-btn">Home</a>
        <a href="udashboard.jsp" class="event-btn">Event</a>
        <a href="profile.jsp" class="profile-btn">Profile</a>
        <a href="login.jsp" class="logout-btn">Logout</a>
    </div>

</div>

<!-- CONTENT -->
<div class="container">

<%
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

PreparedStatement eps = null;
ResultSet ers = null;

try {

    con = DBConnection.getConnection();

    int userId = 1;

    // ===== USER =====
    ps = con.prepareStatement("SELECT * FROM user WHERE user_id=?");
    ps.setInt(1, userId);
    rs = ps.executeQuery();
%>

<div class="profile-card">
    <h1>User Profile</h1>

<%
    if(rs.next()){
%>

    <p><b>Name:</b> <%= rs.getString("name") %></p>
    <p><b>Email:</b> <%= rs.getString("email") %></p>
    <p><b>Phone:</b> <%= rs.getString("mobile") %></p>
    <p><b>Address:</b> <%= rs.getString("address") %></p>
    <div class="button-section">
            <a href="editprofile.jsp" class="btn edit-btn">Edit Profile</a>
            <a href="changepassword.jsp" class="btn password-btn">Change Password</a>
            
        </div>
    





<%
    }

} catch(Exception e) {
    out.println("<h3 style='color:red;'>Error: " + e.getMessage() + "</h3>");
} finally {
    try { if(rs != null) rs.close(); } catch(Exception e){}
    try { if(ps != null) ps.close(); } catch(Exception e){}
    try { if(ers != null) ers.close(); } catch(Exception e){}
    try { if(eps != null) eps.close(); } catch(Exception e){}
    try { if(con != null) con.close(); } catch(Exception e){}
}
%>

</div>

</body>
</html>