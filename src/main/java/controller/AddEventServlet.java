package controller;

import java.io.File;
import java.io.IOException;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;

import dao.AddEventDao;
import model.AddEvent;

@WebServlet("/AddEvent")

@MultipartConfig(
fileSizeThreshold = 1024 * 1024,
maxFileSize = 1024 * 1024 * 5,
maxRequestSize = 1024 * 1024 * 10
)

public class AddEventServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        try {

            /* EVENT NAME */

            String eventName =
            request.getParameter("event_name");

            /* DESCRIPTION */

            String description =
            request.getParameter("description");

            /* BUDGET */

            double budget =
            Double.parseDouble(
            request.getParameter("budget"));

            /* EVENT DATE */

            String eventDateStr =
            request.getParameter("event_date");

            DateTimeFormatter formatter =
            DateTimeFormatter.ofPattern(
            "yyyy-MM-dd'T'HH:mm"
            );

            LocalDateTime eventDate =
            LocalDateTime.parse(
            eventDateStr,
            formatter
            );

            /* LOCATION */

            String location =
            request.getParameter("location");

            /* ACTIVE STATUS */

            String activeParam =
            request.getParameter("is_active");

            boolean isActive = false;

            if(activeParam != null &&
               activeParam.equals("true")){

                isActive = true;
            }

            /* FILE */

            Part filePart =
            request.getPart("qr_code_path");

            String fileName =
            filePart.getSubmittedFileName();

            String uploadPath =
            getServletContext()
            .getRealPath("/")
            + "Images";

            File uploadDir =
            new File(uploadPath);

            if(!uploadDir.exists()){

                uploadDir.mkdirs();
            }

            filePart.write(
            uploadPath +
            File.separator +
            fileName
            );

            String qrCodePath =
            "Images/" + fileName;

            /* SESSION */

            HttpSession session =
            request.getSession(false);

            int createdBy = 1;

            if(session != null &&
               session.getAttribute("id") != null){

                createdBy =
                Integer.parseInt(
                session.getAttribute("id")
                .toString()
                );
            }

            /* MODEL */

            AddEvent event =
            new AddEvent();

            event.setEventName(eventName);

            event.setDescription(description);

            event.setBudget(budget);

            event.setCollectedAmount(0);

            event.setEventDate(eventDate);

            event.setLocation(location);

            event.setActive(isActive);

            event.setQrCodePath(qrCodePath);

            event.setCreatedBy(createdBy);

            /* DAO */

            AddEventDao dao =
            new AddEventDao();

            boolean result =
            dao.insertEvent(event);

            if(result){

                response.sendRedirect(
                "getAddEvent.jsp?success=1"
                );

            }else{

                response.sendRedirect(
                "AddEvent.jsp?error=insertFailed"
                );
            }

        }catch(Exception e){

            e.printStackTrace();

            response.getWriter().println(
            "ERROR : " + e.getMessage()
            );
        }
    }
}