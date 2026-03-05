<%@ include file="header.jsp" %>
    <%@ page import="com.oceanview.resort.dao.RoomDAO" %>
        <%@ page import="com.oceanview.resort.model.Room" %>
            <%@ page import="java.util.List" %>

                <div class="container">
                    <h2>Add New Reservation</h2>

                    <% String errorMessage=(String) request.getAttribute("errorMessage"); if (errorMessage !=null) { %>
                        <div class="error-message">
                            <%= errorMessage %>
                        </div>
                        <% } RoomDAO roomDAO=new RoomDAO(); List<Room> availableRooms = roomDAO.getAvailableRooms();
                            %>

                            <form action="addReservation" method="post">
                                <div class="form-group">
                                    <label for="guestName">Guest Name</label>
                                    <input type="text" id="guestName" name="guestName" required>
                                </div>

                                <div class="form-group">
                                    <label for="address">Address</label>
                                    <textarea id="address" name="address" required rows="3"></textarea>
                                </div>

                                <div class="form-group">
                                    <label for="contactNumber">Contact Number</label>
                                    <input type="text" id="contactNumber" name="contactNumber" required>
                                </div>

                                <div class="form-group">
                                    <label for="roomNumber">Room Type / Number</label>
                                    <select id="roomNumber" name="roomNumber" required>
                                        <option value="">Select a Room</option>
                                        <% for (Room room : availableRooms) { %>
                                            <option value="<%= room.getRoomNumber() %>">
                                                Room <%= room.getRoomNumber() %> - <%= room.getType() %> ($<%=
                                                            room.getPricePerNight() %>/night)
                                            </option>
                                            <% } %>
                                    </select>
                                </div>

                                <div class="form-group">
                                    <label for="checkIn">Check-in Date</label>
                                    <input type="date" id="checkIn" name="checkIn" required>
                                </div>

                                <div class="form-group">
                                    <label for="checkOut">Check-out Date</label>
                                    <input type="date" id="checkOut" name="checkOut" required>
                                </div>

                                <button type="submit" class="btn">Confirm Booking</button>
                                <a href="dashboard.jsp" class="btn btn-secondary">Cancel</a>
                            </form>
                </div>

                <%@ include file="footer.jsp" %>