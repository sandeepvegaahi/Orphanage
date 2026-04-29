package controller;

import java.io.IOException;
import java.sql.Connection;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.AdminDao;
import model.Admin;
import util.DBConnection;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        
        if ("login".equals(action)) {

            String username = request.getParameter("username");
            String password = request.getParameter("password");

            Connection con = DBConnection.getConnection();
            AdminDao dao = new AdminDao(con);

            Admin admin = dao.login(username, password);

            if (admin != null) {

               
                HttpSession oldSession = request.getSession(false);
                if (oldSession != null) {
                    oldSession.invalidate();
                }

              
                HttpSession session = request.getSession(true);
                session.setAttribute("admin", admin);

              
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
}