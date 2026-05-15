<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<%

String id = request.getParameter("user_id");

String name = request.getParameter("name");

String email = request.getParameter("email");

String mobile = request.getParameter("mobile");

String address = request.getParameter("address");

try{

    Connection con = DBConnection.getConnection();

    String sql =
    "UPDATE user SET name=?, email=?, mobile=?, address=? WHERE user_id=?";

    PreparedStatement ps = con.prepareStatement(sql);

    ps.setString(1,name);

    ps.setString(2,email);

    ps.setString(3,mobile);

    ps.setString(4,address);

    ps.setInt(5,Integer.parseInt(id));

    int i = ps.executeUpdate();

    if(i > 0){

        response.sendRedirect("profile.jsp");

    }else{

        out.println("Profile Update Failed");

    }

}catch(Exception e){

    out.println(e);

}

%>