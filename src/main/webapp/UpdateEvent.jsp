<%@ page import="java.sql.*,util.DBConnection" %>

<%
String eventId = request.getParameter("id");

if(eventId == null || eventId.trim().equals("")){
    response.sendRedirect("getAddEvent.jsp");
    return;
}

int id = Integer.parseInt(eventId);

Connection con = DBConnection.getConnection();

PreparedStatement ps =
con.prepareStatement(
"SELECT * FROM event WHERE event_id=?"
);

ps.setInt(1,id);

ResultSet rs = ps.executeQuery();

if(!rs.next()){
    response.sendRedirect("getAddEvent.jsp");
    return;
}

java.sql.Timestamp ts =
rs.getTimestamp("event_date");

String formattedDate = "";

if(ts != null){

    formattedDate =
    ts.toLocalDateTime()
    .toString()
    .substring(0,16);
}
%>

<!DOCTYPE html>

<html>

<head>

<meta charset="UTF-8">

<title>Update Event</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    font-family:'Segoe UI',sans-serif;
    background:linear-gradient(135deg,#667eea,#764ba2);
    min-height:100vh;
}

.main-content{
    display:flex;
    justify-content:center;
    align-items:center;
    padding:40px 20px;
}

.container{
    width:100%;
    max-width:1000px;
    background:rgba(255,255,255,0.15);
    backdrop-filter:blur(15px);
    border-radius:20px;
    padding:40px;
    box-shadow:0 10px 30px rgba(0,0,0,0.3);
}

h2{
    text-align:center;
    color:white;
    margin-bottom:35px;
    font-size:38px;
    font-weight:300;
}

.form-grid{
    display:grid;
    grid-template-columns:1fr 1fr;
    gap:30px;
}

.field{
    display:flex;
    flex-direction:column;
}

.full{
    grid-column:span 2;
}

label{
    color:white;
    margin-bottom:10px;
    font-weight:600;
    font-size:15px;
}

input,
textarea{
    padding:14px;
    border:none;
    border-radius:12px;
    outline:none;
    font-size:15px;
}

textarea{
    resize:none;
}

img{
    margin-top:10px;
    border-radius:12px;
    border:3px solid white;
    background:white;
    padding:5px;
}

.file-input{
    background:none !important;
    color:white;
    padding-left:0;
}

.btn-group{
    display:flex;
    justify-content:center;
    gap:20px;
    margin-top:20px;
}

.save-btn{
    background:#2ecc71;
    color:white;
    border:none;
    padding:14px 40px;
    border-radius:10px;
    font-size:16px;
    font-weight:bold;
    cursor:pointer;
}

.back-btn{
    background:#3498db;
    color:white;
    text-decoration:none;
    padding:14px 40px;
    border-radius:10px;
    font-size:16px;
    font-weight:bold;
}

@media(max-width:768px){

    .form-grid{
        grid-template-columns:1fr;
    }

    .full{
        grid-column:span 1;
    }

    .btn-group{
        flex-direction:column;
    }
}

</style>

</head>

<body>

<%@ include file="navbar.jsp" %>

<div class="main-content">

<div class="container">

<h2>Update Event Details</h2>

<form action="UpdateEvent"
      method="post"
      enctype="multipart/form-data">

<div class="form-grid">

<input type="hidden"
       name="id"
       value="<%= rs.getInt("event_id") %>">

<input type="hidden"
       name="old_qr"
       value="<%= rs.getString("qr_code_path") %>">

<div class="field">

<label>Event Name</label>

<input type="text"
       name="event_name"
       value="<%= rs.getString("event_name") %>"
       required>

</div>

<div class="field">

<label>Budget</label>

<input type="number"
       name="budget"
       value="<%= rs.getDouble("budget") %>"
       required>

</div>

<div class="field">

<label>Description</label>

<textarea name="description"
rows="4"
required><%= rs.getString("description") %></textarea>

</div>

<div class="field">

<label>Event Date</label>

<input type="datetime-local"
       name="event_date"
       value="<%= formattedDate %>"
       required>

</div>

<div class="field">

<label>Location</label>

<input type="text"
       name="location"
       value="<%= rs.getString("location") %>"
       required>

</div>

<div class="full">

<label>Current Payment QR</label>

<br>

<img src="<%= rs.getString("qr_code_path") %>"
width="150"
height="150">

</div>

<div class="full">

<label>Upload New QR</label>

<input type="file"
       name="qr_code_path"
       class="file-input">

</div>

<div class="full">

<div class="btn-group">

<input type="submit"
       value="Save Changes"
       class="save-btn">

<a href="getAddEvent.jsp"
class="back-btn">

Cancel

</a>

</div>

</div>

</div>

</form>

</div>

</div>

</body>

</html>

<%
rs.close();
ps.close();
con.close();
%>