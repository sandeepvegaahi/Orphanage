package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;

import model.Donation;
import util.DBConnection;

public class DonationDao {

    public boolean saveDonation(Donation d) {

        boolean status = false;

        try {

            Connection con = DBConnection.getConnection();

            String sql = "INSERT INTO donations(event_id,user_id,donor_name,mobile,donation_type,amount,payment_proof,item_category,item_description,quantity,address,status) VALUES(?,?,?,?,?,?,?,?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setInt(1, d.getEventId());
            ps.setInt(2, d.getUserId());
            ps.setString(3, d.getDonorName());
            ps.setString(4, d.getMobile());
            ps.setString(5, d.getDonationType());
            ps.setDouble(6, d.getAmount());
            ps.setString(7, d.getPaymentProof());
            ps.setString(8, d.getItemCategory());
            ps.setString(9, d.getItemDescription());
            ps.setInt(10, d.getQuantity());
            ps.setString(11, d.getAddress());
            ps.setString(12, d.getStatus());

            int row = ps.executeUpdate();

            if(row > 0) {

                status = true;
            }

        } catch(Exception e) {

            e.printStackTrace();
        }

        return status;
    }
}