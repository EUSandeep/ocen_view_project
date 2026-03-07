<%@ include file="header.jsp" %>
    <%@ page import="com.oceanview.resort.dao.ReservationDAO" %>
        <%@ page import="com.oceanview.resort.model.Reservation" %>
            <%@ page import="java.util.List" %>

                <div class="container">
                    <h2>Reservation List</h2>

                    <% String status=request.getParameter("status"); String msg=request.getParameter("msg"); if
                        ("success".equals(status)) { %>
                        <div
                            style="color: green; background: #d4edda; padding: 10px; border-radius: 5px; margin-bottom: 20px;">
                            <%= (msg !=null) ? msg : "Action completed successfully!" %>
                        </div>
                        <% } else if ("error".equals(status)) { %>
                            <div
                                style="color: red; background: #f8d7da; padding: 10px; border-radius: 5px; margin-bottom: 20px;">
                                <%= (msg !=null) ? msg : "An error occurred." %>
                            </div>
                            <% } %>

                                <div style="overflow-x: auto;">
                                    <table>
                                        <thead>
                                            <tr>
                                                <th>Res. ID</th>
                                                <th>Room</th>
                                                <th>Guest Name</th>
                                                <th>Contact</th>
                                                <th>Check-in</th>
                                                <th>Check-out</th>
                                                <th>Total Cost</th>
                                                <th>Status</th>
                                                <th>Action</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <% ReservationDAO resDAO=new ReservationDAO(); List<Reservation> list =
                                                resDAO.getAllReservations();
                                                if (list != null && !list.isEmpty()) {
                                                for (Reservation r : list) {
                                                %>
                                                <tr>
                                                    <td>
                                                        <%= r.getId() %>
                                                    </td>
                                                    <td>
                                                        <%= r.getRoomNumber() %>
                                                    </td>
                                                    <td>
                                                        <%= r.getGuestName() %>
                                                    </td>
                                                    <td>
                                                        <%= r.getContactNumber() %>
                                                    </td>
                                                    <td>
                                                        <%= r.getCheckIn() %>
                                                    </td>
                                                    <td>
                                                        <%= r.getCheckOut() %>
                                                    </td>
                                                    <td>$<%= r.getTotalCost() %>
                                                    </td>
                                                    <td>
                                                        <%= r.getStatus() %>
                                                    </td>
                                                    <td>
                                                        <a href="edit_reservation.jsp?id=<%= r.getId() %>"
                                                            class="btn btn-secondary"
                                                            style="padding: 5px 10px; font-size: 0.8rem; background: #ffc107; color: black; border: none; text-decoration: none;">Edit</a>

                                                        <form action="deleteReservation" method="POST"
                                                            style="display:inline;"
                                                            onsubmit="return confirm('Are you sure you want to delete this reservation?')">
                                                            <input type="hidden" name="id" value="<%= r.getId() %>">
                                                            <button type="submit" class="btn btn-danger"
                                                                style="padding: 5px 10px; font-size: 0.8rem; background: #dc3545; color: white; border: none; cursor: pointer;">Delete</button>
                                                        </form>
                                                        <button
                                                            onclick="sendBill('<%= r.getId() %>', '<%= r.getContactNumber() %>', '<%= r.getTotalCost() %>')"
                                                            class="btn btn-secondary"
                                                            style="padding: 5px 10px; font-size: 0.8rem;">Send
                                                            Bill</button>
                                                    </td>
                                                </tr>
                                                <% } } else { %>
                                                    <tr>
                                                        <td colspan="9" style="text-align: center;">No reservations
                                                            found.
                                                        </td>
                                                    </tr>
                                                    <% } %>
                                        </tbody>
                                    </table>
                                </div>

                                <script>
                                    function sendBill(id, contact, amount) {
                                        // Simulate sending bill
                                        alert("Sending bill for Reservation ID: " + id + "\nTo: " + contact + "\nAmount: $" + amount + "\n\n...Sent successfully via SMS!");
                                    }
                                </script>
                </div>

                <%@ include file="footer.jsp" %>