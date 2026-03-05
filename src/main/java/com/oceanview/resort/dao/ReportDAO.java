package com.oceanview.resort.dao;

import com.oceanview.resort.util.DBConnection;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class ReportDAO {

    public BigDecimal calculateMonthlyIncome(int month, int year) {
        BigDecimal totalIncome = BigDecimal.ZERO;
        String sql = "SELECT SUM(total_cost) FROM reservations WHERE MONTH(check_in) = ? AND YEAR(check_in) = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {

            pstmt.setInt(1, month);
            pstmt.setInt(2, year);

            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    totalIncome = rs.getBigDecimal(1);
                    if (totalIncome == null) {
                        totalIncome = BigDecimal.ZERO;
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return totalIncome;
    }
}
