package controller;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.EventDAO;
import model.Event;

@WebServlet("/AddEventServlet")
public class AddEventServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String event_name =
                request.getParameter("event_name");

        String description =
                request.getParameter("description");

        double budget =
                Double.parseDouble(
                request.getParameter("budget"));

        double collected_amount =
                Double.parseDouble(
                request.getParameter("collected_amount"));

        String event_date =
                request.getParameter("event_date");

        String location =
                request.getParameter("location");

        String status =
                request.getParameter("status");

        int is_active =
                Integer.parseInt(
                request.getParameter("is_active"));

        int created_by =
                Integer.parseInt(
                request.getParameter("created_by"));

        Event e = new Event();

        e.setEvent_name(event_name);
        e.setDescription(description);
        e.setBudget(budget);
        e.setCollected_amount(collected_amount);
        e.setEvent_date(event_date);
        e.setLocation(location);
        e.setStatus(status);
        e.setIs_active(is_active);
        e.setCreated_by(created_by);

        EventDAO dao = new EventDAO();

        boolean result =
                dao.addEvent(e);

        if(result) {

            response.sendRedirect(
                    "ViewEventServlet");

        } else {

            response.getWriter().println(
                    "Event Not Added");
        }
    }
}