package controller;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Timestamp;
import java.time.LocalDateTime;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import dao.AddEventDao;
import model.AddEvent;
import util.DBConnection;

@WebServlet("/UpdateEvent")
@MultipartConfig
public class UpdateServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        Connection con = null;

        try {

            AddEvent event1 = new AddEvent();

            /* EVENT ID */

            int eventId =
            Integer.parseInt(
            request.getParameter("id"));

            event1.setEventId(eventId);

            /* EVENT NAME */

            event1.setEventName(
            request.getParameter("event_name"));

            /* DESCRIPTION */

            event1.setDescription(
            request.getParameter("description"));

            /* BUDGET */

            double budget =
            Double.parseDouble(
            request.getParameter("budget"));

            event1.setBudget(budget);

            /* DB CONNECTION */

            con = DBConnection.getConnection();

            /* GET OLD COLLECTED AMOUNT */

            double collectedAmount = 0;

            PreparedStatement getPs =
            con.prepareStatement(
            "SELECT collected_amount FROM event WHERE event_id=?"
            );

            getPs.setInt(1, eventId);

            ResultSet rs = getPs.executeQuery();

            if(rs.next()){

                collectedAmount =
                rs.getDouble("collected_amount");
            }

            rs.close();
            getPs.close();

            event1.setCollectedAmount(
            collectedAmount);

            /* EVENT DATE */

            String dateStr =
            request.getParameter("event_date");

            if(dateStr == null ||
               dateStr.trim().isEmpty()){

                response.sendRedirect(
                "UpdateEvent.jsp?id=" + eventId
                );

                return;
            }

            /* FIXED DATETIME FORMAT */

            LocalDateTime eventDateTime =
            LocalDateTime.parse(dateStr);

            event1.setEventDate(
            eventDateTime);

            /* LOCATION */

            event1.setLocation(
            request.getParameter("location"));

            /* ACTIVE STATUS */

            String activeParam =
            request.getParameter("is_active");

            boolean activeStatus = false;

            if(activeParam != null &&
               activeParam.equals("true")){

                activeStatus = true;
            }

            event1.setActive(activeStatus);

            /* EVENT STATUS */

            if(activeStatus){

                event1.setStatus("UPCOMING");

            }else{

                event1.setStatus("COMPLETED");
            }

            /* QR IMAGE */

            Part filePart =
            request.getPart("qr_code_path");

            String qrPath =
            request.getParameter("old_qr");

            if(filePart != null &&
               filePart.getSize() > 0){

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
                fileName);

                qrPath =
                "Images/" + fileName;
            }

            event1.setQrCodePath(qrPath);

            /* UPDATE QUERY */

            PreparedStatement updatePs =
            con.prepareStatement(

            "UPDATE event SET " +
            "event_name=?, " +
            "description=?, " +
            "budget=?, " +
            "collected_amount=?, " +
            "event_date=?, " +
            "location=?, " +
            "is_active=?, " +
            "status=?, " +
            "qr_code_path=? " +
            "WHERE event_id=?"

            );

            updatePs.setString(
            1,
            event1.getEventName());

            updatePs.setString(
            2,
            event1.getDescription());

            updatePs.setDouble(
            3,
            event1.getBudget());

            updatePs.setDouble(
            4,
            event1.getCollectedAmount());

            updatePs.setTimestamp(
            5,
            Timestamp.valueOf(
            event1.getEventDate()));

            updatePs.setString(
            6,
            event1.getLocation());

            updatePs.setBoolean(
            7,
            event1.isActive());

            updatePs.setString(
            8,
            event1.getStatus());

            updatePs.setString(
            9,
            event1.getQrCodePath());

            updatePs.setInt(
            10,
            event1.getEventId());

            int rows =
            updatePs.executeUpdate();

            updatePs.close();

            if(rows > 0){

                response.sendRedirect(
                "getAddEvent.jsp?updated=1");

            }else{

                response.sendRedirect(
                "UpdateEvent.jsp?id=" + eventId
                );
            }

        }catch(Exception e){

            e.printStackTrace();

            response.sendRedirect(
            "UpdateEvent.jsp?error=1");

        }finally{

            try{

                if(con != null){

                    con.close();
                }

            }catch(Exception e){

                e.printStackTrace();
            }
        }
    }
}