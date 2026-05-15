<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<%

String oldPassword = request.getParameter("oldPassword");

String newPassword = request.getParameter("newPassword");

String confirmPassword = request.getParameter("confirmPassword");

try{

    if(!newPassword.equals(confirmPassword)){

        out.println("<h3 style='color:red;text-align:center;'>");
        out.println("New Password and Confirm Password do not match");
        out.println("</h3>");

    }else{

        Connection con = DBConnection.getConnection();

        int userId = 1;

        // CHECK OLD PASSWORD

        String checkSql =
        "SELECT * FROM user WHERE user_id=? AND password=?";

        PreparedStatement checkPs =
        con.prepareStatement(checkSql);

        checkPs.setInt(1,userId);

        checkPs.setString(2,oldPassword);

        ResultSet rs = checkPs.executeQuery();

        if(rs.next()){

            // UPDATE PASSWORD

            String updateSql =
            "UPDATE user SET password=? WHERE user_id=?";

            PreparedStatement updatePs =
            con.prepareStatement(updateSql);

            updatePs.setString(1,newPassword);

            updatePs.setInt(2,userId);

            int i = updatePs.executeUpdate();

            if(i > 0){

                response.sendRedirect("profile.jsp");

            }else{

                out.println("Password Update Failed");

            }

        }else{

            out.println("<h3 style='color:red;text-align:center;'>");
            out.println("Current Password Incorrect");
            out.println("</h3>");

        }

    }

}catch(Exception e){

    out.println(e);

}

%>