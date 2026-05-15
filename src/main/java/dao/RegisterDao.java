package dao;

import util.DBConnection;
import model.Register;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class RegisterDao {

    // Check duplicate email or mobile
    public boolean isUserExists(String email, String mobile) {
        boolean exists = false;
        try {
            Connection con = DBConnection.getConnection();
            String query = "SELECT * FROM user WHERE email=? OR mobile=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, email);
            ps.setString(2, mobile);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                exists = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return exists;
    }

    // Check only email (used for forgot password)
    public boolean isEmailExists(String email) {
        boolean exists = false;
        try {
            Connection con = DBConnection.getConnection();
            String query = "SELECT * FROM user WHERE email=?";
            PreparedStatement ps = con.prepareStatement(query);
            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                exists = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return exists;
    }

    // Register user
    public boolean registerUser(Register user) {
        boolean status = false;
        try {
            Connection con = DBConnection.getConnection();
            String query = "INSERT INTO user(name,email,mobile,password,address) VALUES(?,?,?,?,?)";
            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(1, user.getName());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getMobile());
            ps.setString(4, user.getPassword());
            ps.setString(5, user.getAddress());

            int row = ps.executeUpdate();
            if (row > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }

    // ✅ Reset password
    public boolean resetPassword(String email, String newPassword) {
        boolean status = false;
        try {
            Connection con = DBConnection.getConnection();
            String query = "UPDATE user SET password=? WHERE email=?";
            PreparedStatement ps = con.prepareStatement(query);

            ps.setString(1, newPassword);
            ps.setString(2, email);

            int row = ps.executeUpdate();
            if (row > 0) {
                status = true;
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return status;
    }
}