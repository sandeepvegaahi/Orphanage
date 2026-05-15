package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.Timestamp;
import java.time.LocalDateTime;

import model.AddEvent;
import util.DBConnection;

public class AddEventDao {

    /* STATUS */

    private String calculateStatus(
            LocalDateTime eventDateTime) {

        LocalDateTime now =
        LocalDateTime.now();

        LocalDateTime start =
        eventDateTime.minusHours(1);

        LocalDateTime end =
        eventDateTime.plusHours(1);

        if(now.isBefore(start)){

            return "UPCOMING";

        }else if(now.isAfter(start)
              && now.isBefore(end)){

            return "ONGOING";

        }else{

            return "COMPLETED";
        }
    }

    /* INSERT EVENT */

    public boolean insertEvent(
            AddEvent event) {

        boolean status = false;

        String eventStatus =
        calculateStatus(
        event.getEventDate()
        );

        String sql =
        "INSERT INTO event(" +
        "event_name," +
        "description," +
        "budget," +
        "collected_amount," +
        "event_date," +
        "location," +
        "status," +
        "is_active," +
        "qr_code_path," +
        "created_by" +
        ") VALUES(?,?,?,?,?,?,?,?,?,?)";

        try {

            Connection con =
            DBConnection.getConnection();

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setString(
            1,
            event.getEventName());

            ps.setString(
            2,
            event.getDescription());

            ps.setDouble(
            3,
            event.getBudget());

            ps.setDouble(
            4,
            0);

            ps.setTimestamp(
            5,
            Timestamp.valueOf(
            event.getEventDate()));

            ps.setString(
            6,
            event.getLocation());

            ps.setString(
            7,
            eventStatus);

            ps.setBoolean(
            8,
            event.isActive());

            ps.setString(
            9,
            event.getQrCodePath());

            ps.setInt(
            10,
            event.getCreatedBy());

            int rows =
            ps.executeUpdate();

            if(rows > 0){

                status = true;
            }

            ps.close();
            con.close();

        }catch(Exception e){

            e.printStackTrace();
        }

        return status;
    }

    /* DELETE EVENT */

    public boolean deleteEvent(int id) {

        boolean status = false;

        String sql =
        "DELETE FROM event WHERE event_id=?";

        try {

            Connection con =
            DBConnection.getConnection();

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setInt(1, id);

            int rows =
            ps.executeUpdate();

            if(rows > 0){

                status = true;
            }

            ps.close();
            con.close();

        }catch(Exception e){

            e.printStackTrace();
        }

        return status;
    }

    /* UPDATE EVENT */

    public boolean updateEvent(
            AddEvent event) {

        boolean status = false;

        String sql =
        "UPDATE event SET " +
        "event_name=?, " +
        "description=?, " +
        "budget=?, " +
        "collected_amount=?, " +
        "event_date=?, " +
        "location=?, " +
        "status=?, " +
        "is_active=?, " +
        "qr_code_path=? " +
        "WHERE event_id=?";

        try {

            Connection con =
            DBConnection.getConnection();

            PreparedStatement ps =
            con.prepareStatement(sql);

            ps.setString(1,
            event.getEventName());

            ps.setString(2,
            event.getDescription());

            ps.setDouble(3,
            event.getBudget());

            ps.setDouble(4,
            event.getCollectedAmount());

            ps.setTimestamp(
            5,
            Timestamp.valueOf(
            event.getEventDate()));

            ps.setString(6,
            event.getLocation());

            ps.setString(7,
            event.getStatus());

            ps.setBoolean(8,
            event.isActive());

            ps.setString(9,
            event.getQrCodePath());

            ps.setInt(10,
            event.getEventId());

            int rows =
            ps.executeUpdate();

            if(rows > 0){

                status = true;
            }

            ps.close();
            con.close();

        }catch(Exception e){

            e.printStackTrace();
        }

        return status;
    }
}