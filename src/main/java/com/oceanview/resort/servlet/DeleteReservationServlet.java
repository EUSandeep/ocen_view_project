package com.oceanview.resort.servlet;

import com.oceanview.resort.dao.ReservationDAO;
import com.oceanview.resort.dao.RoomDAO;
import com.oceanview.resort.model.Reservation;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/deleteReservation")
public class DeleteReservationServlet extends HttpServlet {
    private ReservationDAO reservationDAO;
    private RoomDAO roomDAO;

    public void init() {
        reservationDAO = new ReservationDAO();
        roomDAO = new RoomDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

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
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("view_reservations.jsp?status=error&msg=Error processing deletion");
        }
    }
}
