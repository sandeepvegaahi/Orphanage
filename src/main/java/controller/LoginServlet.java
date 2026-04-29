package controller;

import dao.LoginDao;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        LoginDao dao = new LoginDao();

        if (dao.validateUser(email, password)) {

            HttpSession session = request.getSession();
            session.setAttribute("user", email);

            response.getWriter().println("Login Successful!");

            // 👉 later you can redirect:
            // response.sendRedirect("dashboard.jsp");

        } else {
            response.getWriter().println("Invalid Email or Password!");
        }
    }
}