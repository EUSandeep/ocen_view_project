package com.oceanview.resort.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

import com.oceanview.resort.model.Reservation;
import com.oceanview.resort.util.DBConnection;

public class ReservationDAO {

    public boolean addReservation(Reservation reservation) {
        String sql = "INSERT INTO reservations (room_number, guest_name, address, contact_number, check_in, check_out, total_cost, status) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, reservation.getRoomNumber());
            pstmt.setString(2, reservation.getGuestName());
            pstmt.setString(3, reservation.getAddress());
            pstmt.setString(4, reservation.getContactNumber());
            pstmt.setDate(5, reservation.getCheckIn());
            pstmt.setDate(6, reservation.getCheckOut());
            pstmt.setBigDecimal(7, reservation.getTotalCost());
            pstmt.setString(8, reservation.getStatus());

            int rowsAffected = pstmt.executeUpdate();
            return rowsAffected > 0;

        } catch (SQLException e) {
            System.err.println("SQLException: " + e.getMessage());
            return false;
        }
    }

    public List<Reservation> getAllReservations() {
        List<Reservation> reservations = new ArrayList<>();
        String sql = "SELECT * FROM reservations ORDER BY reservation_id DESC"; // Latest first

        try (Connection conn = DBConnection.getConnection();
                Statement stmt = conn.createStatement();
                ResultSet rs = stmt.executeQuery(sql)) {

            while (rs.next()) {
                Reservation res = new Reservation();
                res.setId(rs.getInt("reservation_id"));
                res.setRoomNumber(rs.getString("room_number"));
                res.setGuestName(rs.getString("guest_name"));
                res.setAddress(rs.getString("address"));
                res.setContactNumber(rs.getString("contact_number"));
                res.setCheckIn(rs.getDate("check_in"));
                res.setCheckOut(rs.getDate("check_out"));
                res.setTotalCost(rs.getBigDecimal("total_cost"));
                res.setStatus(rs.getString("status"));
                reservations.add(res);
            }
        } catch (SQLException e) {
            System.err.println("SQLException: " + e.getMessage());
        }
        return reservations;
    }

    public Reservation getReservationById(int id) {
        Reservation res = null;
        String sql = "SELECT * FROM reservations WHERE reservation_id = ?";

        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, id);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    res = new Reservation();
                    res.setId(rs.getInt("reservation_id"));
                    res.setRoomNumber(rs.getString("room_number"));
                    res.setGuestName(rs.getString("guest_name"));
                    res.setAddress(rs.getString("address"));
                    res.setContactNumber(rs.getString("contact_number"));
                    res.setCheckIn(rs.getDate("check_in"));
                    res.setCheckOut(rs.getDate("check_out"));
                    res.setTotalCost(rs.getBigDecimal("total_cost"));
                    res.setStatus(rs.getString("status"));
                }
            }
        } catch (SQLException e) {
            System.err.println("SQLException: " + e.getMessage());
        }
        return res;
    }

    public boolean updateReservation(Reservation reservation) {
        String sql = "UPDATE reservations SET room_number=?, guest_name=?, address=?, contact_number=?, check_in=?, check_out=?, total_cost=?, status=? WHERE reservation_id=?";

        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setString(1, reservation.getRoomNumber());
            pstmt.setString(2, reservation.getGuestName());
            pstmt.setString(3, reservation.getAddress());
            pstmt.setString(4, reservation.getContactNumber());
            pstmt.setDate(5, reservation.getCheckIn());
            pstmt.setDate(6, reservation.getCheckOut());
            pstmt.setBigDecimal(7, reservation.getTotalCost());
            pstmt.setString(8, reservation.getStatus());
            pstmt.setInt(9, reservation.getId());

            return pstmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("SQLException: " + e.getMessage());
            return false;
        }
    }

    public boolean deleteReservation(int id) {
        String sql = "DELETE FROM reservations WHERE reservation_id = ?";

        try (Connection conn = DBConnection.getConnection();
                PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, id);
            return pstmt.executeUpdate() > 0;

        } catch (SQLException e) {
            System.err.println("SQLException: " + e.getMessage());
            return false;
        }
    }
}
