package com.oceanview.resort.servlet;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Date;
import java.time.temporal.ChronoUnit;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.oceanview.resort.dao.ReservationDAO;
import com.oceanview.resort.dao.RoomDAO;
import com.oceanview.resort.model.Reservation;
import com.oceanview.resort.model.Room;

@WebServlet("/addReservation")
public class ReservationServlet extends HttpServlet {

    private ReservationDAO reservationDAO;
    private RoomDAO roomDAO;

    @Override
    public void init() {
        reservationDAO = new ReservationDAO();
        roomDAO = new RoomDAO();
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            String guestName = request.getParameter("guestName");
            String address = request.getParameter("address");
            String contactNumber = request.getParameter("contactNumber");
            String roomNumber = request.getParameter("roomNumber");
            Date checkIn = Date.valueOf(request.getParameter("checkIn"));
            Date checkOut = Date.valueOf(request.getParameter("checkOut"));

            // Calculate total cost
            long days = ChronoUnit.DAYS.between(checkIn.toLocalDate(), checkOut.toLocalDate());
            if (days <= 0) {
                days = 1; // Minimum 1 day charge
            }
            Room room = roomDAO.getRoomByNumber(roomNumber);
            BigDecimal totalCost = room.getPricePerNight().multiply(BigDecimal.valueOf(days));

            Reservation callback = new Reservation(roomNumber, guestName, address, contactNumber, checkIn, checkOut,
                    totalCost);

            if (reservationDAO.addReservation(callback)) {
                // Update room status to 'Booked'
                roomDAO.updateRoomStatus(roomNumber, "Booked");

                // Redirect with success message (or to list)
                response.sendRedirect("view_reservations.jsp?status=success&msg=New reservation created successfully!");
            } else {
                request.setAttribute("errorMessage", "Failed to add reservation.");
                request.getRequestDispatcher("add_reservation.jsp").forward(request, response);
            }

        } catch (IllegalArgumentException | NullPointerException e) {
            System.err.println("Error: " + e.getMessage());
            request.setAttribute("errorMessage", "Error processing reservation: " + e.getMessage());
            request.getRequestDispatcher("add_reservation.jsp").forward(request, response);
        }
    }
}
