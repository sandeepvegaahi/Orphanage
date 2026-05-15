package controller;

import dao.RegisterDao;
import model.Register;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String mobile = request.getParameter("mobile");
        String password = request.getParameter("password");
        String address = request.getParameter("address");

        // Basic validation
        if (name.isEmpty() || email.isEmpty() || mobile.isEmpty() || password.isEmpty()) {
            response.getWriter().println("All fields are required!");
            return;
        }

        RegisterDao dao = new RegisterDao();

        // Duplicate check
        if (dao.isUserExists(email, mobile )) {
            response.getWriter().println("Email or Mobile already exists!");
            return;
        }

        // Set model
        Register user = new Register();
        user.setName(name);
        user.setEmail(email);
        user.setMobile(mobile);
        user.setPassword(password);
        user.setAddress(address);

        // Save user
        if (dao.registerUser(user)) {
            response.getWriter().println("Registration Successful!");
        } else {
            response.getWriter().println("Registration Failed!");
        }
    }
}