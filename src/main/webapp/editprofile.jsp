<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Profile</title>

<style>

body{
    font-family:'Segoe UI';
    background:#eef2f7;
}

.container{
    width:450px;
    margin:60px auto;
    background:white;
    padding:30px;
    border-radius:15px;
    box-shadow:0 5px 15px rgba(0,0,0,0.1);
}

h2{
    text-align:center;
    color:#2563eb;
    margin-bottom:25px;
}

input{
    width:100%;
    padding:12px;
    margin:12px 0;
    border:1px solid #ccc;
    border-radius:8px;
}

.update-btn{
    width:100%;
    padding:12px;
    border:none;
    background:#2563eb;
    color:white;
    border-radius:8px;
    font-size:16px;
    font-weight:bold;
    cursor:pointer;
}

</style>
</head>

<body>

<div class="container">

<h2>Edit Profile</h2>

<%
Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

try{

    con = DBConnection.getConnection();

    int userId = 1;

    String sql = "SELECT * FROM user WHERE user_id=?";

    ps = con.prepareStatement(sql);

    ps.setInt(1,userId);

    rs = ps.executeQuery();

    if(rs.next()){

%>

<form action="updateprofile.jsp" method="post">

    <input type="hidden"
           name="user_id"
           value="<%= rs.getInt("user_id") %>">

    <input type="text"
           name="name"
           value="<%= rs.getString("name") %>"
           required>

    <input type="email"
           name="email"
           value="<%= rs.getString("email") %>"
           required>

    <input type="text"
           name="mobile"
           value="<%= rs.getString("mobile") %>"
           required>

    <input type="text"
           name="address"
           value="<%= rs.getString("address") %>"
           required>

    <button type="submit" class="update-btn">
        OK
    </button>

</form>

<%
    }

}catch(Exception e){
    out.println(e);
}
finally{

    try{ if(rs!=null) rs.close(); }catch(Exception e){}
    try{ if(ps!=null) ps.close(); }catch(Exception e){}
    try{ if(con!=null) con.close(); }catch(Exception e){}
}
%>

</div>

</body>
</html>