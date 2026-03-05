package com.oceanview.resort.util;

import java.math.BigDecimal;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;

public class PricingCalculator {

    public static BigDecimal calculateTotalCost(LocalDate checkIn, LocalDate checkOut, BigDecimal pricePerNight) {
        long days = ChronoUnit.DAYS.between(checkIn, checkOut);

        // As per tests, minimum charge is 1 night (even for same day checkout or
        // negative dates)
        if (days <= 0) {
            days = 1;
        }

        return pricePerNight.multiply(BigDecimal.valueOf(days));
    }
}
