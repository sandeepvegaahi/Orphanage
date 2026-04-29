package controller;

import dao.RegisterDao;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/forgot")
public class ForgotPasswordServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String newPassword = request.getParameter("newPassword");

        RegisterDao dao = new RegisterDao();

        // Check if user exists
        if (!dao.isUserExists(email, "")) {
            response.getWriter().println("Email not registered!");
            return;
        }

        // Reset password
        if (dao.resetPassword(email, newPassword)) {
            response.getWriter().println("Password updated successfully!");
        } else {
            response.getWriter().println("Failed to update password!");
        }
    }
}