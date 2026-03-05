<%@ include file="header.jsp" %>

    <div style="
        background: rgba(255,255,255,0.92);
        border-radius: 16px;
        box-shadow: 0 8px 32px rgba(31,38,135,0.2);
        padding: 2rem 2.5rem;
        margin: 2rem auto;
        max-width: 1100px;
        width: 93%;
    ">
        <h2 style="margin: 0 0 1.5rem 0; font-size: 1.4rem; color: #222;">Welcome, <%= currentUser.getUsername() %>!
        </h2>

        <!-- Exact 2-column layout: Image Left, Cards Right -->
        <div style="display: grid; grid-template-columns: 46% 1fr; gap: 2rem; align-items: start;">

            <!-- Left: Resort Image -->
            <img src="images/dashboard_hero.png" alt="Ocean View Resort Lobby"
                style="width: 100%; height: 100%; min-height: 450px; max-height: 530px; object-fit: cover; border-radius: 10px;">

            <!-- Right: 3x2 Grid of Action Cards -->
            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.2rem;">

                <!-- Card 1 -->
                <div
                    style="background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); padding: 1.5rem; text-align: center;">
                    <h3 style="color: #007bff; margin: 0 0 0.5rem 0; font-size: 1.05rem;">Add Reservation</h3>
                    <p style="color: #555; font-size: 0.88rem; margin: 0 0 1.2rem 0;">Register a new guest and book a
                        room.</p>
                    <a href="add_reservation.jsp"
                        style="display: inline-block; background: #007bff; color: white; border-radius: 5px; padding: 9px 22px; text-decoration: none; font-weight: bold; font-size: 0.9rem;">New
                        Booking</a>
                </div>

                <!-- Card 2 -->
                <div
                    style="background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); padding: 1.5rem; text-align: center;">
                    <h3 style="color: #007bff; margin: 0 0 0.5rem 0; font-size: 1.05rem;">View Reservations</h3>
                    <p style="color: #555; font-size: 0.88rem; margin: 0 0 1.2rem 0;">See all current and past bookings.
                    </p>
                    <a href="view_reservations.jsp"
                        style="display: inline-block; background: #007bff; color: white; border-radius: 5px; padding: 9px 22px; text-decoration: none; font-weight: bold; font-size: 0.9rem;">View
                        List</a>
                </div>

                <!-- Card 3 -->
                <div
                    style="background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); padding: 1.5rem; text-align: center;">
                    <h3 style="color: #007bff; margin: 0 0 0.5rem 0; font-size: 1.05rem;">Room Status</h3>
                    <p style="color: #555; font-size: 0.88rem; margin: 0 0 1.2rem 0;">Check available and reserved
                        rooms.</p>
                    <a href="rooms_view.jsp"
                        style="display: inline-block; background: #007bff; color: white; border-radius: 5px; padding: 9px 22px; text-decoration: none; font-weight: bold; font-size: 0.9rem;">Check
                        Rooms</a>
                </div>

                <!-- Card 4 -->
                <div
                    style="background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); padding: 1.5rem; text-align: center;">
                    <h3 style="color: #007bff; margin: 0 0 0.5rem 0; font-size: 1.05rem;">Reports</h3>
                    <p style="color: #555; font-size: 0.88rem; margin: 0 0 1.2rem 0;">Generate monthly income reports.
                    </p>
                    <a href="income_report.jsp"
                        style="display: inline-block; background: #007bff; color: white; border-radius: 5px; padding: 9px 22px; text-decoration: none; font-weight: bold; font-size: 0.9rem;">View
                        Income</a>
                </div>

                <!-- Card 5 -->
                <div
                    style="background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); padding: 1.5rem; text-align: center;">
                    <h3 style="color: #007bff; margin: 0 0 0.5rem 0; font-size: 1.05rem;">Resort Info</h3>
                    <p style="color: #555; font-size: 0.88rem; margin: 0 0 1.2rem 0;">Update or view resort details.</p>
                    <a href="resort_details.jsp"
                        style="display: inline-block; background: #007bff; color: white; border-radius: 5px; padding: 9px 22px; text-decoration: none; font-weight: bold; font-size: 0.9rem;">Details</a>
                </div>

                <!-- Card 6 -->
                <div
                    style="background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); padding: 1.5rem; text-align: center;">
                    <h3 style="color: #007bff; margin: 0 0 0.5rem 0; font-size: 1.05rem;">Help</h3>
                    <p style="color: #555; font-size: 0.88rem; margin: 0 0 1.2rem 0;">User guide for new staff.</p>
                    <a href="help.jsp"
                        style="display: inline-block; background: #007bff; color: white; border-radius: 5px; padding: 9px 22px; text-decoration: none; font-weight: bold; font-size: 0.9rem;">Get
                        Help</a>
                </div>

            </div><!-- end cards grid -->
        </div><!-- end outer 2-col grid -->
    </div>

    <%@ include file="footer.jsp" %>