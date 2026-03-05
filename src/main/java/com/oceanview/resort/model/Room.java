package com.oceanview.resort.model;

import java.math.BigDecimal;

public class Room {
    private String roomNumber;
    private String type;
    private BigDecimal pricePerNight;
    private String status;

    public Room() {}

    public Room(String roomNumber, String type, BigDecimal pricePerNight, String status) {
        this.roomNumber = roomNumber;
        this.type = type;
        this.pricePerNight = pricePerNight;
        this.status = status;
    }

    public String getRoomNumber() { return roomNumber; }
    public void setRoomNumber(String roomNumber) { this.roomNumber = roomNumber; }

    public String getType() { return type; }
    public void setType(String type) { this.type = type; }

    public BigDecimal getPricePerNight() { return pricePerNight; }
    public void setPricePerNight(BigDecimal pricePerNight) { this.pricePerNight = pricePerNight; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
