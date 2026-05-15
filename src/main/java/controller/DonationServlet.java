package controller;

import dao.DonationDao;
import model.Donation;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/donation")
public class DonationServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String type = request.getParameter("donation_type");

            Donation d = new Donation();

            d.setEventId(Integer.parseInt(request.getParameter("event_id")));
            d.setUserId(Integer.parseInt(request.getParameter("user_id")));
            d.setDonorName(request.getParameter("donor_name"));
            d.setMobile(request.getParameter("mobile"));
            d.setDonationType(type);

            // MONEY DONATION

            if("MONEY".equalsIgnoreCase(type)) {

                String amount = request.getParameter("amount");

                if(amount != null && !amount.isEmpty()) {

                    d.setAmount(Double.parseDouble(amount));

                } else {

                    d.setAmount(0);
                }

                d.setPaymentProof(
                        request.getParameter("payment_proof"));

                d.setQuantity(0);

                d.setAddress("");

                d.setItemCategory(
                        request.getParameter("item_category"));

                d.setItemDescription(
                        request.getParameter("item_description"));
            }

            // ITEM DONATION

            else if("ITEM".equalsIgnoreCase(type)) {

                String qty = request.getParameter("quantity");

                if(qty != null && !qty.isEmpty()) {

                    d.setQuantity(Integer.parseInt(qty));

                } else {

                    d.setQuantity(1);
                }

                String address =
                        request.getParameter("house_no") + ", " +
                        request.getParameter("street") + ", " +
                        request.getParameter("city") + ", " +
                        request.getParameter("district") + ", " +
                        request.getParameter("state");

                d.setAddress(address);

                d.setAmount(0);

                d.setPaymentProof("ITEM");

                d.setItemCategory(
                        request.getParameter("item_category"));

                d.setItemDescription(
                        request.getParameter("item_description"));
            }

            d.setStatus("Pending");

            DonationDao dao = new DonationDao();

            boolean status = dao.saveDonation(d);

            if(status) {

                response.sendRedirect("success.jsp");

            } else {

                response.sendRedirect("donate.jsp");
            }

        } catch(Exception e) {

            e.printStackTrace();

            response.getWriter().println(e);
        }
    }
}