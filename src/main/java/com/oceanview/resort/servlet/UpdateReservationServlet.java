package com.oceanview.resort.servlet;

import com.oceanview.resort.dao.ReservationDAO;
import com.oceanview.resort.dao.RoomDAO;
import com.oceanview.resort.model.Reservation;
import com.oceanview.resort.model.Room;
import com.oceanview.resort.util.PricingCalculator;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Date;

@WebServlet("/updateReservation")
public class UpdateReservationServlet extends HttpServlet {
    private ReservationDAO reservationDAO;
    private RoomDAO roomDAO;

    public void init() {
        reservationDAO = new ReservationDAO();
        roomDAO = new RoomDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(request.getParameter("id"));
            String guestName = request.getParameter("guestName");
            String address = request.getParameter("address");
            String contactNumber = request.getParameter("contactNumber");
            String roomNumber = request.getParameter("roomNumber");
            String oldRoomNumber = request.getParameter("oldRoomNumber");
            Date checkIn = Date.valueOf(request.getParameter("checkIn"));
            Date checkOut = Date.valueOf(request.getParameter("checkOut"));
            String status = request.getParameter("status");

            // Re-calculate cost if dates or room changed
            Room room = roomDAO.getRoomByNumber(roomNumber);
            BigDecimal totalCost = PricingCalculator.calculateTotalCost(
                    checkIn.toLocalDate(),
                    checkOut.toLocalDate(),
                    room.getPricePerNight());

            Reservation res = new Reservation();
            res.setId(id);
            res.setRoomNumber(roomNumber);
            res.setGuestName(guestName);
            res.setAddress(address);
            res.setContactNumber(contactNumber);
            res.setCheckIn(checkIn);
            res.setCheckOut(checkOut);
            res.setTotalCost(totalCost);
            res.setStatus(status);

            if (reservationDAO.updateReservation(res)) {
                // If room changed, update statuses
                if (!roomNumber.equals(oldRoomNumber)) {
                    roomDAO.updateRoomStatus(oldRoomNumber, "Available");
                    roomDAO.updateRoomStatus(roomNumber, "Booked");
                }
                response.sendRedirect("view_reservations.jsp?status=success&msg=Reservation updated successfully");
            } else {
                response.sendRedirect("edit_reservation.jsp?id=" + id + "&status=error&msg=Update failed");
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("view_reservations.jsp?status=error&msg=Error processing update");
        }
    }
}
