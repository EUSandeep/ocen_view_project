<%@ include file="header.jsp" %>
    <%@ page import="com.oceanview.resort.dao.ReservationDAO" %>
        <%@ page import="com.oceanview.resort.dao.RoomDAO" %>
            <%@ page import="com.oceanview.resort.model.Reservation" %>
                <%@ page import="com.oceanview.resort.model.Room" %>
                    <%@ page import="java.util.List" %>

                        <% int id=Integer.parseInt(request.getParameter("id")); ReservationDAO resDAO=new
                            ReservationDAO(); Reservation res=resDAO.getReservationById(id); RoomDAO roomDAO=new
                            RoomDAO(); List<Room> rooms = roomDAO.getAllRooms();

                            if (res == null) {
                            response.sendRedirect("view_reservations.jsp?status=error&msg=Reservation not found");
                            return;
                            }
                            %>

                            <div class="container" style="max-width: 600px;">
                                <h2>Edit Reservation</h2>

                                <form action="updateReservation" method="POST">
                                    <input type="hidden" name="id" value="<%= res.getId() %>">
                                    <input type="hidden" name="oldRoomNumber" value="<%= res.getRoomNumber() %>">

                                    <div class="form-group">
                                        <label>Guest Name</label>
                                        <input type="text" name="guestName" value="<%= res.getGuestName() %>" required
                                            class="form-control">
                                    </div>

                                    <div class="form-group">
                                        <label>Address</label>
                                        <textarea name="address" required
                                            class="form-control"><%= res.getAddress() %></textarea>
                                    </div>

                                    <div class="form-group">
                                        <label>Contact Number</label>
                                        <input type="text" name="contactNumber" value="<%= res.getContactNumber() %>"
                                            required class="form-control">
                                    </div>

                                    <div class="form-group">
                                        <label>Room Number</label>
                                        <select name="roomNumber" required class="form-control">
                                            <% for (Room room : rooms) { String
                                                selected=room.getRoomNumber().equals(res.getRoomNumber()) ? "selected"
                                                : "" ; %>
                                                <option value="<%= room.getRoomNumber() %>" <%=selected %>>
                                                    <%= room.getRoomNumber() %> (<%= room.getType() %>) - $<%=
                                                                room.getPricePerNight() %>/night
                                                </option>
                                                <% } %>
                                        </select>
                                    </div>

                                    <div class="form-group">
                                        <label>Check-in Date</label>
                                        <input type="date" name="checkIn" value="<%= res.getCheckIn() %>" required
                                            class="form-control">
                                    </div>

                                    <div class="form-group">
                                        <label>Check-out Date</label>
                                        <input type="date" name="checkOut" value="<%= res.getCheckOut() %>" required
                                            class="form-control">
                                    </div>

                                    <div class="form-group">
                                        <label>Status</label>
                                        <select name="status" class="form-control">
                                            <option value="Booked" <%="Booked" .equals(res.getStatus()) ? "selected"
                                                : "" %>>Booked</option>
                                            <option value="Checked-in" <%="Checked-in" .equals(res.getStatus())
                                                ? "selected" : "" %>>Checked-in</option>
                                            <option value="Checked-out" <%="Checked-out" .equals(res.getStatus())
                                                ? "selected" : "" %>>Checked-out</option>
                                            <option value="Cancelled" <%="Cancelled" .equals(res.getStatus())
                                                ? "selected" : "" %>>Cancelled</option>
                                        </select>
                                    </div>

                                    <button type="submit" class="btn">Update Reservation</button>
                                    <a href="view_reservations.jsp" class="btn btn-secondary">Cancel</a>
                                </form>
                            </div>

                            <%@ include file="footer.jsp" %>