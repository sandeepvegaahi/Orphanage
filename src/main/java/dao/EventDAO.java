package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;

import model.Event;
import util.DBConnection;

public class EventDAO {

    // ADD EVENT

    public boolean addEvent(Event e) {

        boolean status = false;

        try {

            Connection con =
                    DBConnection.getConnection();

            String sql =
            "insert into event(event_name,description,budget,collected_amount,event_date,location,status,is_active,created_by) values(?,?,?,?,?,?,?,?,?)";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setString(1, e.getEvent_name());
            ps.setString(2, e.getDescription());
            ps.setDouble(3, e.getBudget());
            ps.setDouble(4, e.getCollected_amount());
            ps.setString(5, e.getEvent_date());
            ps.setString(6, e.getLocation());
            ps.setString(7, e.getStatus());
            ps.setInt(8, e.getIs_active());
            ps.setInt(9, e.getCreated_by());

            int row = ps.executeUpdate();

            if(row > 0) {

                status = true;
            }

        } catch(Exception ex) {

            ex.printStackTrace();
        }

        return status;
    }



    // VIEW EVENTS

    public ArrayList<Event> getAllEvents() {

        ArrayList<Event> list = new ArrayList<>();

        try {

            Connection con =
                    DBConnection.getConnection();

            String sql =
                    "select * from event";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ResultSet rs =
                    ps.executeQuery();

            while(rs.next()) {

                Event e = new Event();

                e.setEvent_id(rs.getInt("event_id"));
                e.setEvent_name(rs.getString("event_name"));
                e.setDescription(rs.getString("description"));
                e.setBudget(rs.getDouble("budget"));
                e.setCollected_amount(rs.getDouble("collected_amount"));
                e.setEvent_date(rs.getString("event_date"));
                e.setLocation(rs.getString("location"));
                e.setStatus(rs.getString("status"));
                e.setIs_active(rs.getInt("is_active"));
                e.setCreated_by(rs.getInt("created_by"));
                e.setCreated_at(rs.getString("created_at"));

                list.add(e);
            }

        } catch(Exception e) {

            e.printStackTrace();
        }

        return list;
    }



    // SEARCH EVENTS

    public ArrayList<Event> searchEvent(String keyword) {

        ArrayList<Event> list = new ArrayList<>();

        try {

            Connection con =
                    DBConnection.getConnection();

            String sql =
            "select * from event where event_name like ? or location like ?";

            PreparedStatement ps =
                    con.prepareStatement(sql);

            ps.setString(1, "%" + keyword + "%");
            ps.setString(2, "%" + keyword + "%");

            ResultSet rs =
                    ps.executeQuery();

            while(rs.next()) {

                Event e = new Event();

                e.setEvent_id(rs.getInt("event_id"));
                e.setEvent_name(rs.getString("event_name"));
                e.setDescription(rs.getString("description"));
                e.setBudget(rs.getDouble("budget"));
                e.setCollected_amount(rs.getDouble("collected_amount"));
                e.setEvent_date(rs.getString("event_date"));
                e.setLocation(rs.getString("location"));
                e.setStatus(rs.getString("status"));
                e.setIs_active(rs.getInt("is_active"));
                e.setCreated_by(rs.getInt("created_by"));
                e.setCreated_at(rs.getString("created_at"));

                list.add(e);
            }

        } catch(Exception e) {

            e.printStackTrace();
        }

        return list;
    }

}