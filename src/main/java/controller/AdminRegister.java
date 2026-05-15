package controller;
import java.io.IOException;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.sql.Connection;
import java.util.Base64;

import javax.crypto.Cipher;
import javax.crypto.KeyGenerator;
import javax.crypto.NoSuchPaddingException;
import javax.crypto.SecretKey;
import javax.crypto.spec.GCMParameterSpec;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.AdminDao;
import util.DBConnection;

@WebServlet("/AdminRegister")
public class AdminRegister extends HttpServlet {

	private final static int IV_BYTE_LENGTH = 12;
	private static final int TAG_BIT_LENGTH = 128;
	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

	    
		String username = request.getParameter("username");
	    String password = request.getParameter("password");
	    System.out.println(password);
		SecretKey sk=null;
	    byte [] b =null;

	    try {
			KeyGenerator kg = KeyGenerator.getInstance("AES");
			kg.init(256);
			
			sk =kg.generateKey();
			
			b = new byte[IV_BYTE_LENGTH];
			new SecureRandom().nextBytes(b);
			
		
		} catch (NoSuchAlgorithmException e) {
			
			e.printStackTrace();
		}
	    Connection con = DBConnection.getConnection();
	    AdminDao dao = new AdminDao(con);

	    String cpsw = passwordEncryption(password, sk, b);
	    int i =dao.registerAdmin(username,cpsw);
	    if(i>0) {
	    	response.sendRedirect("index.jsp");
	    }else {
	    	System.out.print("fail");
	    }
	}	
	    	public static String passwordEncryption(String psw, SecretKey key, byte[] iv) {
	    	    try {
	    	        Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");

	    	        GCMParameterSpec spec = new GCMParameterSpec(128, iv);

	    	        cipher.init(Cipher.ENCRYPT_MODE, key, spec);

	    	        byte[] encrypted = cipher.doFinal(psw.getBytes());

	    	        return Base64.getEncoder().encodeToString(encrypted);

	    	    } catch (Exception e) {
	    	        e.printStackTrace();
	    	    }
	    	    return null;
	    	}
	    
	    
	 
	

}
