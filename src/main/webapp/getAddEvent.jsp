<%@ page import="java.sql.*,util.DBConnection,java.time.*" %>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">

<title>Event List</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    font-family:'Segoe UI',sans-serif;
    background:linear-gradient(120deg,#74ebd5,#9face6);
}

.container{
    width:95%;
    margin:auto;
    padding:18px;
}

.header{
    display:flex;
    justify-content:space-between;
    align-items:center;
    margin-bottom:18px;
    flex-wrap:wrap;
    gap:10px;
}

.header h2{
    color:white;
    font-size:32px;
}

.add-btn{
    background:#2ecc71;
    color:white;
    padding:10px 18px;
    text-decoration:none;
    border-radius:8px;
    font-weight:bold;
    transition:0.3s;
    font-size:14px;
}

.add-btn:hover{
    background:#27ae60;
}

.card-grid{
    display:flex;
    flex-wrap:wrap;
    gap:16px;
    justify-content:center;
}

.card{
    width:260px;
    background:rgba(255,255,255,0.92);
    padding:15px;
    border-radius:14px;
    box-shadow:0 6px 18px rgba(0,0,0,0.18);
    transition:0.3s;
}

.card:hover{
    transform:translateY(-4px);
}

.card h3{
    color:#2c3e50;
    margin-bottom:8px;
    font-size:20px;
    text-align:center;
}

.card p{
    font-size:13px;
    margin:5px 0;
    line-height:1.4;
}

.badge{
    padding:4px 10px;
    border-radius:20px;
    color:white;
    font-size:11px;
    font-weight:bold;
}

.upcoming{
    background:#3498db;
}

.ongoing{
    background:#f39c12;
}

.completed{
    background:#2ecc71;
}

.active-enable{
    background:#2ecc71;
    color:white;
    padding:4px 10px;
    border-radius:20px;
    font-size:11px;
    font-weight:bold;
}

.active-disable{
    background:#e74c3c;
    color:white;
    padding:4px 10px;
    border-radius:20px;
    font-size:11px;
    font-weight:bold;
}

.card img{
    display:block;
    margin:12px auto;
    width:70px;
    height:70px;
    border-radius:8px;
    object-fit:cover;
    border:1px solid #ddd;
}

.actions{
    display:flex;
    justify-content:center;
    align-items:center;
    gap:8px;
    margin-top:12px;
}

.btn-update{
    background:#2980b9;
    color:white;
    padding:8px 14px;
    text-decoration:none;
    border-radius:6px;
    font-weight:bold;
    transition:0.3s;
    font-size:13px;
}

.btn-update:hover{
    background:#21618c;
}

.btn-delete{
    background:#e74c3c;
    color:white;
    padding:8px 14px;
    text-decoration:none;
    border-radius:6px;
    font-weight:bold;
    transition:0.3s;
    display:inline-block;
    font-size:13px;
}

.btn-delete:hover{
    background:#c0392b;
}

</style>

</head>

<body>

<%@ include file="navbar.jsp" %>

<div class="container">

<div class="header">

<h2>Event Dashboard</h2>

<a class="add-btn" href="AddEvent.jsp">

+ Add Event

</a>

</div>

<div class="card-grid">

<%

try{

    Connection con = DBConnection.getConnection();

    PreparedStatement ps =
    con.prepareStatement(
    "SELECT * FROM event ORDER BY event_date ASC"
    );

    ResultSet rs = ps.executeQuery();

    while(rs.next()){

        int i = rs.getInt("event_id");

        String status = rs.getString("status");

        boolean isActive = rs.getBoolean("is_active");

        Timestamp eventTimestamp =
        rs.getTimestamp("event_date");

        LocalDateTime eventDateTime =
        eventTimestamp.toLocalDateTime();

        LocalDateTime currentDateTime =
        LocalDateTime.now();

        /* AUTO STATUS UPDATE */

        if(currentDateTime.isAfter(eventDateTime)){

            status = "COMPLETED";

            isActive = false;

        }else{

            status = "UPCOMING";

            isActive = true;
        }

        /* GET SUCCESS DONATION AMOUNT */

        double collectedAmount = 0;

        PreparedStatement amountPs =
        con.prepareStatement(
        "SELECT SUM(amount) FROM donations WHERE event_id=? AND status='SUCCESS'"
        );

        amountPs.setInt(1, i);

        ResultSet amountRs =
        amountPs.executeQuery();

        if(amountRs.next()){

            collectedAmount =
            amountRs.getDouble(1);

            if(amountRs.wasNull()){

                collectedAmount = 0;
            }
        }

        amountRs.close();
        amountPs.close();

        /* UPDATE EVENT TABLE */

        PreparedStatement updatePs =
        con.prepareStatement(
        "UPDATE event SET status=?, is_active=?, collected_amount=? WHERE event_id=?"
        );

        updatePs.setString(1, status);

        updatePs.setBoolean(2, isActive);

        updatePs.setDouble(3, collectedAmount);

        updatePs.setInt(4, i);

        updatePs.executeUpdate();

        updatePs.close();

        double remainingAmount =
        collectedAmount -rs.getDouble("budget") ;

        if(remainingAmount < 0){

            remainingAmount = 0;
        }

        String statusClass = "";

        if("UPCOMING".equalsIgnoreCase(status)){

            statusClass = "upcoming";

        }else if("ONGOING".equalsIgnoreCase(status)){

            statusClass = "ongoing";

        }else{

            statusClass = "completed";
        }

%>

<div class="card">

<h3>

<%= rs.getString("event_name") %>

</h3>

<p>

<b>ID:</b>

<%= i %>

</p>

<p>

<b>Description:</b>

<%= rs.getString("description") %>

</p>

<p>

<b>Budget:</b>

Rs: <%= rs.getDouble("budget") %>

</p>

<p>

<b>Collected:</b>

Rs: <%= collectedAmount %>

</p>

<p>

<b>Remaining:</b>

Rs: <%= remainingAmount %>

</p>

<p>

<b>Date:</b>

<%= eventDateTime %>

</p>

<p>

<b>Location:</b>

<%= rs.getString("location") %>

</p>

<p>

<b>Status:</b>

<span class="badge <%= statusClass %>">

<%= status %>

</span>

</p>

<p>

<b>Active:</b>

<span class="<%= isActive ? "active-enable" : "active-disable" %>">

<%= isActive ? "Enable" : "Disable" %>

</span>

</p>

<img src="<%= rs.getString("qr_code_path") %>">

<div class="actions">

<a class="btn-update"
href="UpdateEvent.jsp?id=<%=i%>">

Update

</a>

<a class="btn-delete"
href="DeleteEvent?id=<%=i%>"
onclick="return confirm('Delete this event?');">

Delete

</a>

</div>

</div>

<%
    }

    rs.close();
    ps.close();
    con.close();

}catch(Exception e){

    e.printStackTrace();
}
%>

</div>

</div>

</body>

</html>