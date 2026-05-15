package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;

import model.Admin;

public class AdminDao {

    private Connection con;

    public AdminDao(Connection con) {
        this.con = con;
    }
    
    
    public String getAdmin(String name) {
    	String sql = "select * from admin where username='"+name+"'";
    	
    	try {
    	Statement st =con.createStatement();
    	System.out.println(sql);
    	ResultSet rs = st.executeQuery(sql);

    	while(rs.next()) {
    		System.out.println("------>---"+rs.getString(3));
    		return rs.getString(3);
    	}
    	}catch (Exception e) {
			
    		e.printStackTrace(); 
		}
    	return null;
    		
	}
    
    public int registerAdmin(String username, String password) {

        Admin admin = null;
        int i=0;
        try {
            String sql = "insert into admin (username, password, created_at)  values(?,?,NOW())";
            
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, username);
            ps.setString(2, password);

             i=ps.executeUpdate();
            return i;

        } catch (Exception e) {
            e.printStackTrace();
        }
		return i;

    	
    }
    

    public Admin login(String username, String password) {

    	System.out.println(username+"    "+password);
        Admin admin = null;

        try {
            String sql = "SELECT * FROM admin WHERE username=? AND password=?";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, username);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                admin = new Admin();
                admin.setAdminId(rs.getInt("admin_id"));
                admin.setUsername(rs.getString("username"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return admin;
    }
}