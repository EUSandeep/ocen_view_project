package com.oceanview.resort.model;

import java.math.BigDecimal;
import java.sql.Date;

public class Reservation {
    private int id;
    private String roomNumber;
    private String guestName;
    private String address;
    private String contactNumber;
    private Date checkIn;
    private Date checkOut;
    private BigDecimal totalCost;
    private String status;

    public Reservation() {}

    public Reservation(String roomNumber, String guestName, String address, String contactNumber, Date checkIn, Date checkOut, BigDecimal totalCost) {
        this.roomNumber = roomNumber;
        this.guestName = guestName;
        this.address = address;
        this.contactNumber = contactNumber;
        this.checkIn = checkIn;
        this.checkOut = checkOut;
        this.totalCost = totalCost;
        this.status = "Booked";
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getRoomNumber() { return roomNumber; }
    public void setRoomNumber(String roomNumber) { this.roomNumber = roomNumber; }

    public String getGuestName() { return guestName; }
    public void setGuestName(String guestName) { this.guestName = guestName; }

    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }

    public String getContactNumber() { return contactNumber; }
    public void setContactNumber(String contactNumber) { this.contactNumber = contactNumber; }

    public Date getCheckIn() { return checkIn; }
    public void setCheckIn(Date checkIn) { this.checkIn = checkIn; }

    public Date getCheckOut() { return checkOut; }
    public void setCheckOut(Date checkOut) { this.checkOut = checkOut; }

    public BigDecimal getTotalCost() { return totalCost; }
    public void setTotalCost(BigDecimal totalCost) { this.totalCost = totalCost; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
