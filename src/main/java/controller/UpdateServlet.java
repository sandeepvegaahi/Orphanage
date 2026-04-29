package controller;

import java.io.IOException;
import java.time.LocalDateTime;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.AddEventDao;
import model.AddEvent;

@WebServlet("/UpdateEvent")
public class UpdateServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            int id = Integer.parseInt(request.getParameter("event_id"));

            AddEvent event1 = new AddEvent();

            event1.setEventId(id);
            event1.setEventName(request.getParameter("event_name"));
            event1.setDescription(request.getParameter("description"));
            event1.setBudget(Double.parseDouble(request.getParameter("budget")));
            event1.setCollectedAmount(Double.parseDouble(request.getParameter("collected_amount")));

            // ✅ FIXED DATE
            String dateStr = request.getParameter("event_date");

            if (dateStr == null || dateStr.trim().isEmpty()) {
                response.sendRedirect("getAddEvent.jsp?error=dateRequired");
                return;
            }

            LocalDateTime eventDateTime = LocalDateTime.parse(dateStr);
            event1.setEventDate(eventDateTime);

            event1.setLocation(request.getParameter("location"));

            // ❌ REMOVED (IMPORTANT)
            // event1.setStatus(request.getParameter("status"));

            event1.setActive(Boolean.parseBoolean(request.getParameter("is_active")));

            String qr = request.getParameter("qr_code_path");

            if (qr == null || qr.trim().isEmpty()) {
                qr = request.getParameter("old_qr");
            } else {
                qr = "Images/" + qr;
            }

            event1.setQrCodePath(qr);

            AddEventDao dao = new AddEventDao();
            boolean updated = dao.updateEvent(event1);

            if (updated) {
                response.sendRedirect("getAddEvent.jsp?updated=1");
            } else {
                response.sendRedirect("getAddEvent.jsp?error=updateFailed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("getAddEvent.jsp?error=exception");
        }
    }
}