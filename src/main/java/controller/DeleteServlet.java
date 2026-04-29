package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.AddEventDao;

@WebServlet("/DeleteEvent")
public class DeleteServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
           
            String idParam = request.getParameter("id");

            if (idParam == null || idParam.trim().isEmpty()) {
                response.sendRedirect("getAddEvent.jsp?error=invalid");
                return;
            }

            int id = Integer.parseInt(idParam);

        
            AddEventDao dao = new AddEventDao();
            boolean deleted = dao.deleteEvent(id);

            if (deleted) {
                response.sendRedirect("getAddEvent.jsp?deleted=1");
            } else {
                response.sendRedirect("getAddEvent.jsp?error=deleteFailed");
            }

        } catch (NumberFormatException e) {
          
            response.sendRedirect("getAddEvent.jsp?error=invalidId");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("getAddEvent.jsp?error=exception");
        }
    }
}