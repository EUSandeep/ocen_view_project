package com.oceanview.resort.util;

import org.junit.jupiter.api.Test;
import java.math.BigDecimal;
import java.time.LocalDate;
import static org.junit.jupiter.api.Assertions.assertEquals;

public class PricingCalculatorTest {

    @Test
    public void testCalculateTotalCost_StandardBooking() {
        // Arrange
        LocalDate checkIn = LocalDate.of(2026, 3, 10);
        LocalDate checkOut = LocalDate.of(2026, 3, 14); // 4 nights
        BigDecimal pricePerNight = new BigDecimal("150.00");

        // Act
        BigDecimal totalCost = PricingCalculator.calculateTotalCost(checkIn, checkOut, pricePerNight);

        // Assert
        assertEquals(new BigDecimal("600.00"), totalCost, "Total cost should be 4 nights * 150 = 600");
    }

    @Test
    public void testCalculateTotalCost_SameDayCheckOut() {
        // Arrange
        LocalDate checkIn = LocalDate.of(2026, 3, 10);
        LocalDate checkOut = LocalDate.of(2026, 3, 10); // 0 nights physically, billed as 1 minimum
        BigDecimal pricePerNight = new BigDecimal("150.00");

        // Act
        BigDecimal totalCost = PricingCalculator.calculateTotalCost(checkIn, checkOut, pricePerNight);

        // Assert
        assertEquals(new BigDecimal("150.00"), totalCost, "Minimum charge of 1 night applies");
    }

    @Test
    public void testCalculateTotalCost_NegativeDays() {
        // Arrange
        LocalDate checkIn = LocalDate.of(2026, 3, 15);
        LocalDate checkOut = LocalDate.of(2026, 3, 10); // Invalid dates
        BigDecimal pricePerNight = new BigDecimal("150.00");

        // Act
        BigDecimal totalCost = PricingCalculator.calculateTotalCost(checkIn, checkOut, pricePerNight);

        // Assert
        // Assuming system policy charges at least 1 night for booking errors, or throws
        // exception.
        // For simplicity in TDD example, we bounded it to Math.max(1, days).
        assertEquals(new BigDecimal("150.00"), totalCost, "Should default to 1 night minimum for invalid dates");
    }
}
