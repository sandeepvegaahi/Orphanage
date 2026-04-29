package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.Timestamp;
import java.time.LocalDateTime;

import model.AddEvent;

public class AddEventDao {

    private String jdbcURL = "jdbc:mysql://localhost:3306/Orphanage?useSSL=false&serverTimezone=UTC";
    private String jdbcUsername = "root";
    private String jdbcPassword = "root";

    private Connection getConnection() throws Exception {
        Class.forName("com.mysql.cj.jdbc.Driver");
        return DriverManager.getConnection(jdbcURL, jdbcUsername, jdbcPassword);
    }

    // ✅ FIXED STATUS LOGIC
    private String calculateStatus(LocalDateTime eventDateTime) {

        LocalDateTime now = LocalDateTime.now();

        if (eventDateTime == null) {
            return "upcoming";
        }

        // 🔥 1 hour window for ongoing
        LocalDateTime start = eventDateTime.minusHours(1);
        LocalDateTime end = eventDateTime.plusHours(1);

        if (now.isAfter(start) && now.isBefore(end)) {
            return "ongoing";
        } else if (now.isBefore(start)) {
            return "upcoming";
        } else {
            return "completed";
        }
    }

    // ================= INSERT =================
    public boolean insertEvent(AddEvent event) {

        boolean status = false;
        
       
        
        event.setCreatedBy(1);

        String sql = "INSERT INTO event (event_name, description, budget, collected_amount, event_date, location, status, is_active, qr_code_path, created_by) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = getConnection();
        		
        		
        		
        		
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, event.getEventName());
            ps.setString(2, event.getDescription());
            ps.setDouble(3, event.getBudget());
            ps.setDouble(4, event.getCollectedAmount());

            LocalDateTime eventDateTime = event.getEventDate();

            ps.setTimestamp(5, Timestamp.valueOf(eventDateTime));

            ps.setString(6, event.getLocation());

            ps.setString(7, calculateStatus(eventDateTime));

            ps.setBoolean(8, event.isActive());
            ps.setString(9, event.getQrCodePath());
            ps.setInt(10, event.getCreatedBy());

            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // ================= UPDATE =================
    public boolean updateEvent(AddEvent event) {

        boolean status = false;

        String sql = "UPDATE event SET event_name=?, description=?, budget=?, collected_amount=?, event_date=?, location=?, status=?, is_active=?, qr_code_path=? WHERE event_id=?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, event.getEventName());
            ps.setString(2, event.getDescription());
            ps.setDouble(3, event.getBudget());
            ps.setDouble(4, event.getCollectedAmount());

            LocalDateTime eventDateTime = event.getEventDate();

            ps.setTimestamp(5, Timestamp.valueOf(eventDateTime));

            ps.setString(6, event.getLocation());

            ps.setString(7, calculateStatus(eventDateTime));

            ps.setBoolean(8, event.isActive());
            ps.setString(9, event.getQrCodePath());
            ps.setInt(10, event.getEventId());

            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }

    // ================= DELETE =================
    public boolean deleteEvent(int eventId) {

        boolean status = false;

        String sql = "DELETE FROM event WHERE event_id=?";

        try (Connection con = getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, eventId);
            status = ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return status;
    }
}