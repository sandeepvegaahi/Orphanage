<%@ page language="java" contentType="text/html; charset=UTF-8"%>

<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<title>User Dashboard</title>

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
    width:95%;
    margin:auto;
    padding:30px 0;
}

.top-bar{
    display:flex;
    justify-content:flex-end;
    margin-bottom:20px;
}

.history-btn{
    padding:12px 24px;
    background:#10b981;
    color:white;
    text-decoration:none;
    border-radius:10px;
    font-weight:bold;
    transition:0.3s;
}

.history-btn:hover{
    background:#059669;
}

.welcome-box{
    background:linear-gradient(135deg,#4f46e5,#7c3aed);
    padding:35px;
    border-radius:20px;
    color:white;
    margin-bottom:35px;
}

.welcome-box h1{
    font-size:40px;
}

.card-container{
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(330px,1fr));
    gap:25px;
}

.card{
    background:white;
    border-radius:18px;
    padding:22px;
    box-shadow:0 5px 18px rgba(0,0,0,0.08);
}

.card h3{
    color:#2563eb;
    margin-bottom:10px;
}

.card p{
    margin:10px 0;
    color:#555;
}

.button-section{
    margin-top:20px;
    text-align:center;
}

.donate-btn{
    padding:12px 25px;
    background:#ec4899;
    color:white;
    text-decoration:none;
    border-radius:10px;
    font-weight:bold;
}

</style>

</head>

<body>

<jsp:include page="unavbar.jsp"/>

<div class="container">

    <!-- Donation History Button -->
    <div class="top-bar">

        <a href="donationhistory.jsp" class="history-btn">
            Donation History
        </a>

    </div>

    <div class="welcome-box">

        <h1>Welcome User</h1>

        <p>Donate and support orphan children</p>

    </div>

    <div class="card-container">

<%

try{

    Connection con = DBConnection.getConnection();

    String query = "SELECT * FROM event";

    PreparedStatement ps = con.prepareStatement(query);

    ResultSet rs = ps.executeQuery();

    while(rs.next()){

%>

        <div class="card">

            <h3>
                <%= rs.getString("event_name") %>
            </h3>

            <p>
                <%= rs.getString("description") %>
            </p>

            <p>
                <b>Budget:</b>
                ₹ <%= rs.getDouble("budget") %>
            </p>

            <p>
                <b>Collected:</b>
                ₹ <%= rs.getDouble("collected_amount") %>
            </p>

            <p>
                <b>Date:</b>
                <%= rs.getString("event_date") %>
            </p>

            <p>
                <b>Location:</b>
                <%= rs.getString("location") %>
            </p>

            <div class="button-section">

                <a href="donate.jsp?event_id=<%=rs.getInt("event_id")%>"
                   class="donate-btn">

                   Donate

                </a>

            </div>

        </div>

<%

    }

}catch(Exception e){

    out.println(e);

}

%>

    </div>

</div>

</body>
</html>