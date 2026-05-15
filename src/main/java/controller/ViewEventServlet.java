package controller;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.EventDAO;
import model.Event;

@WebServlet("/ViewEventServlet")
public class ViewEventServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        EventDAO dao = new EventDAO();

        ArrayList<Event> list =
                dao.getAllEvents();

        request.setAttribute("events", list);

        RequestDispatcher rd =
                request.getRequestDispatcher("ViewEvent.jsp");

        rd.forward(request, response);
    }
}