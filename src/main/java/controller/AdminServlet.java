package controller;

import java.io.IOException;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.sql.Connection;
import java.util.Base64;

import javax.crypto.Cipher;
import javax.crypto.KeyGenerator;
import javax.crypto.SecretKey;
import javax.crypto.spec.GCMParameterSpec;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.AdminDao;
import model.Admin;
import util.DBConnection;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {
	
	
	private final static int IV_BYTE_LENGTH = 12;
	private static final int TAG_BIT_LENGTH = 128;
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        
        if ("login".equals(action)) {

            String username = request.getParameter("username");
            String password = request.getParameter("password");
            
            Connection con = DBConnection.getConnection();
            AdminDao dao = new AdminDao(con);
            SecretKey sk=null;
    	    byte [] b =null;

    	    try {
    			KeyGenerator kg = KeyGenerator.getInstance("AES");
    			kg.init(256);
    			
    			sk =kg.generateKey();
    			
    			b = new byte[IV_BYTE_LENGTH];
    			new SecureRandom().nextBytes(b);
    			
    		
    		} catch (NoSuchAlgorithmException e) {
    			// TODO Auto-generated catch block
    			e.printStackTrace();
    		} 
    	   String ppsw = dao.getAdmin(username);
    	   System.out.println("====>"+ppsw);
           
			Admin admin = dao.login(username, ppsw);
			System.out.println(admin);
            if (admin != null) {

               
                HttpSession oldSession = request.getSession(false);
                if (oldSession != null) {
                    oldSession.invalidate();
                }

               
                HttpSession session = request.getSession(true);
                session.setAttribute("admin", admin);
                session.setAttribute("id", admin.getAdminId());
                session.setMaxInactiveInterval(120);

                response.sendRedirect("dashboard.jsp");

            } else {
                request.setAttribute("error", "Invalid Username or Password");
                request.getRequestDispatcher("index.jsp").forward(request, response);
            }
        }

      
        else if ("logout".equals(action)) {

            HttpSession session = request.getSession(false);
            if (session != null) {
                session.invalidate();
            }

            response.sendRedirect("index.jsp?msg=logout");
        }
    }
    
    public static String decrypt(String cipherText, SecretKey key, byte[] iv) {
    	try {
            Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");

            GCMParameterSpec spec = new GCMParameterSpec(128, iv);

            cipher.init(Cipher.DECRYPT_MODE, key, spec);

            byte[] decoded = Base64.getDecoder().decode(cipherText);

            byte[] plainText = cipher.doFinal(decoded);

            return new String(plainText);

        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
    
       
    
}