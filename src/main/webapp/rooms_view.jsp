<%@ include file="header.jsp" %>
    <%@ page import="com.oceanview.resort.dao.RoomDAO" %>
        <%@ page import="com.oceanview.resort.model.Room" %>
            <%@ page import="java.util.List" %>
                <%@ page import="java.util.ArrayList" %>

                    <% RoomDAO roomDAO=new RoomDAO(); List<Room> allRooms = roomDAO.getAllRooms();
                        List<Room> availableRooms = new ArrayList<Room>();
                                List<Room> reservedRooms = new ArrayList<Room>();

                                        for (Room r : allRooms) {
                                        if ("Available".equalsIgnoreCase(r.getStatus())) {
                                        availableRooms.add(r);
                                        } else {
                                        reservedRooms.add(r);
                                        }
                                        }
                                        %>

                                        <div class="container">
                                            <h2>Room Status</h2>

                                            <div class="tabs" style="margin-bottom: 20px;">
                                                <button class="btn" onclick="openTab('available')">Available Rooms (<%=
                                                        availableRooms.size() %>)</button>
                                                <button class="btn btn-secondary"
                                                    onclick="openTab('reserved')">Reserved/Booked (<%=
                                                        reservedRooms.size() %>)</button>
                                            </div>

                                            <div id="available" class="tab-content">
                                                <h3>Available Rooms</h3>
                                                <table>
                                                    <thead>
                                                        <tr>
                                                            <th>Room #</th>
                                                            <th>Type</th>
                                                            <th>Price/Night</th>
                                                            <th>Status</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <% for (Room r : availableRooms) { %>
                                                            <tr>
                                                                <td>
                                                                    <%= r.getRoomNumber() %>
                                                                </td>
                                                                <td>
                                                                    <%= r.getType() %>
                                                                </td>
                                                                <td>$<%= r.getPricePerNight() %>
                                                                </td>
                                                                <td style="color: green; font-weight: bold;">
                                                                    <%= r.getStatus() %>
                                                                </td>
                                                            </tr>
                                                            <% } %>
                                                    </tbody>
                                                </table>
                                            </div>

                                            <div id="reserved" class="tab-content" style="display:none;">
                                                <h3>Reserved Rooms</h3>
                                                <table>
                                                    <thead>
                                                        <tr>
                                                            <th>Room #</th>
                                                            <th>Type</th>
                                                            <th>Price/Night</th>
                                                            <th>Status</th>
                                                        </tr>
                                                    </thead>
                                                    <tbody>
                                                        <% for (Room r : reservedRooms) { %>
                                                            <tr>
                                                                <td>
                                                                    <%= r.getRoomNumber() %>
                                                                </td>
                                                                <td>
                                                                    <%= r.getType() %>
                                                                </td>
                                                                <td>$<%= r.getPricePerNight() %>
                                                                </td>
                                                                <td style="color: red; font-weight: bold;">
                                                                    <%= r.getStatus() %>
                                                                </td>
                                                            </tr>
                                                            <% } %>
                                                    </tbody>
                                                </table>
                                            </div>

                                            <script>
                                                function openTab(tabName) {
                                                    document.getElementById('available').style.display = 'none';
                                                    document.getElementById('reserved').style.display = 'none';
                                                    document.getElementById(tabName).style.display = 'block';
                                                }
                                            </script>
                                        </div>

                                        <%@ include file="footer.jsp" %>