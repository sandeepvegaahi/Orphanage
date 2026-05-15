package controller;

import dao.LoginDao;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        LoginDao dao = new LoginDao();

        User u = dao.validateUser(email, password);

        if(u.getUserId() > 0) {

            HttpSession session = request.getSession();

            // STORE EMAIL
            session.setAttribute("user", email);

            // STORE USER ID
            session.setAttribute("user_id", u.getUserId());
            System.out.println("==============>"+u.getName()+"            "+u.getUserId());
            session.setAttribute("name", u.getName());
            session.setAttribute("mobile", u.getMobile());
            response.sendRedirect("udashboard.jsp");

        } else {

            response.getWriter().println("Invalid Email or Password!");
        }
    }
}