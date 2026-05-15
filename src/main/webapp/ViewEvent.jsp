<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Events</title>

<style>

body{
    font-family:'Segoe UI';
    background:#f4f4f4;
    margin:0;
}

.container{
    padding:20px;
}

h1{
    text-align:center;
    margin-bottom:25px;
}

table{
    width:100%;
    border-collapse:collapse;
    background:white;
    box-shadow:0px 4px 10px rgba(0,0,0,0.2);
}

th{
    background:#007bff;
    color:white;
    padding:14px;
}

td{
    padding:12px;
    text-align:center;
    border-bottom:1px solid #ddd;
}

tr:hover{
    background:#f1f1f1;
}

</style>

</head>

<body>

<!-- NAVBAR -->

<jsp:include page="unavbar.jsp"/>

<div class="container">

<h1>View Events</h1>

<table>

<tr>
    <th>Event ID</th>
    <th>Event Name</th>
    <th>Description</th>
    <th>Budget</th>
    <th>Collected Amount</th>
    <th>Event Date</th>
    <th>Location</th>
    <th>Status</th>
</tr>

<%

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

try{

Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/orphanage",
"root",
"root"
);

String sql="SELECT * FROM event";

ps=con.prepareStatement(sql);

rs=ps.executeQuery();

while(rs.next()){

%>

<tr>

<td><%= rs.getInt("event_id") %></td>

<td><%= rs.getString("event_name") %></td>

<td><%= rs.getString("description") %></td>

<td><%= rs.getDouble("budget") %></td>

<td><%= rs.getDouble("collected_amount") %></td>

<td><%= rs.getString("event_date") %></td>

<td><%= rs.getString("location") %></td>

<td><%= rs.getString("status") %></td>

</tr>

<%
}

}catch(Exception e){
out.println(e);
}

%>

</table>

</div>

</body>
</html>