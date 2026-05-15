package dao;

import util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import model.User;

public class LoginDao {

    // RETURN USER ID
    public User validateUser(String email, String password) {

        int userId = 0;
        User  u =  new User();

        try {

            Connection con = DBConnection.getConnection();

            String query =
                "SELECT * FROM user WHERE email=? AND password=?";

            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {
            	u.setUserId(rs.getInt("user_id"));
            	System.out.println(rs.getString("name")+"     ---->");
            	u.setName(rs.getString("name"));
            	u.setEmail(rs.getString("email"));
            	u.setMobile(rs.getString("mobile"));
            	u.setAddress(rs.getString("address"));
            	

                return u; 
            }

        } catch(Exception e) {

            e.printStackTrace();
        }

        return u;
    }
}