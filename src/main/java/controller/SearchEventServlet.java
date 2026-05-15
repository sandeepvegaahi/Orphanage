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

@WebServlet("/SearchEventServlet")
public class SearchEventServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        String keyword =
                request.getParameter("keyword");

        EventDAO dao = new EventDAO();

        ArrayList<Event> list =
                dao.searchEvent(keyword);

        request.setAttribute("events", list);

        RequestDispatcher rd =
                request.getRequestDispatcher("ViewEvent.jsp");

        rd.forward(request, response);
    }
}