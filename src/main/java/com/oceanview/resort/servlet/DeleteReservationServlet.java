package com.oceanview.resort.servlet;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.oceanview.resort.dao.ReservationDAO;
import com.oceanview.resort.dao.RoomDAO;
import com.oceanview.resort.model.Reservation;

@WebServlet("/deleteReservation")
public class DeleteReservationServlet extends HttpServlet {

    private ReservationDAO reservationDAO;
    private RoomDAO roomDAO;

    @Override
    public void init() {
        reservationDAO = new ReservationDAO();
        roomDAO = new RoomDAO();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    private void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(request.getParameter("id"));
            Reservation res = reservationDAO.getReservationById(id);

            if (res != null) {
                String roomNumber = res.getRoomNumber();
                if (reservationDAO.deleteReservation(id)) {
                    // Update room status back to Available
                    roomDAO.updateRoomStatus(roomNumber, "Available");
                    response.sendRedirect("view_reservations.jsp?status=success&msg=Reservation deleted successfully");
                } else {
                    response.sendRedirect("view_reservations.jsp?status=error&msg=Failed to delete reservation");
                }
            } else {
                response.sendRedirect("view_reservations.jsp?status=error&msg=Reservation not found");
            }
        } catch (NumberFormatException e) {
            System.err.println("Error: " + e.getMessage());
            response.sendRedirect("view_reservations.jsp?status=error&msg=Error processing deletion");
        }
    }
}
