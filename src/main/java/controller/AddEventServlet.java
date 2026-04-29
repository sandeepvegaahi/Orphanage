package controller;

import java.io.File;
import java.io.IOException;
import java.time.LocalDateTime;

import javax.servlet.*;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.AddEventDao;
import model.AddEvent;

@WebServlet("/AddEvent")


@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,
    maxFileSize = 1024 * 1024 * 5,
    maxRequestSize = 1024 * 1024 * 10
)
public class AddEventServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String eventName = request.getParameter("event_name");
        String description = request.getParameter("description");

        double budget = Double.parseDouble(request.getParameter("budget"));

        
        String collectedStr = request.getParameter("collected_amount");
        double collectedAmount = 0;
        if (collectedStr != null && !collectedStr.isEmpty()) {
            collectedAmount = Double.parseDouble(collectedStr);
        }

        
        String eventDateStr = request.getParameter("event_date");
        LocalDateTime eventDate = LocalDateTime.parse(eventDateStr);

        String location = request.getParameter("location");
        boolean isActive = Boolean.parseBoolean(request.getParameter("is_active"));

       
        Part filePart = request.getPart("qr_code_path");
        String fileName = filePart.getSubmittedFileName();

        String uploadPath = getServletContext().getRealPath("") + "Images";

        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) uploadDir.mkdir();

        filePart.write(uploadPath + File.separator + fileName);

        String qrCodePath = "Images/" + fileName;

       
        AddEvent event = new AddEvent();
        event.setEventName(eventName);
        event.setDescription(description);
        event.setBudget(budget);
        event.setCollectedAmount(collectedAmount);
        event.setEventDate(eventDate);
        event.setLocation(location);
        event.setActive(isActive);
        event.setQrCodePath(qrCodePath);

        AddEventDao dao = new AddEventDao();

        if (dao.insertEvent(event)) {
            response.sendRedirect("AddEvent.jsp?success=1");
        } else {
            response.sendRedirect("AddEvent.jsp?error=1");
        }
    }
}