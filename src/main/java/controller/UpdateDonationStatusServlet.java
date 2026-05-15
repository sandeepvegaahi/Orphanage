package controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import util.DBConnection;

@WebServlet("/UpdateDonationStatusServlet")
public class UpdateDonationStatusServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String donationId =
                request.getParameter("donation_id");

        String status =
                request.getParameter("status");

        Connection con = null;
        PreparedStatement ps = null;

        try {

            con = DBConnection.getConnection();

            String query =
                    "UPDATE donations SET status=? WHERE donation_id=?";

            ps = con.prepareStatement(query);

            ps.setString(1, status);

            ps.setInt(2, Integer.parseInt(donationId));

            int rows = ps.executeUpdate();

            if(rows > 0){

                System.out.println("Donation status updated successfully");

            }else{

                System.out.println("Failed to update donation status");
            }

        } catch (Exception e) {

            e.printStackTrace();

        } finally {

            try {

                if(ps != null)
                    ps.close();

                if(con != null)
                    con.close();

            } catch (Exception e) {

                e.printStackTrace();
            }
        }

        response.sendRedirect("Donation.jsp");
    }
}