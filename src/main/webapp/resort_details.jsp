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
        <h2 style="margin: 0 0 1.5rem 0; font-size: 1.4rem; color: #222;">Resort Details &amp; Amenities</h2>

        <!-- 2-column layout: Image Left, Info Cards Right -->
        <div style="display: grid; grid-template-columns: 46% 1fr; gap: 2rem; align-items: start;">

            <!-- Left: Luxury Room Image -->
            <img src="images/luxury_room.png" alt="Luxury Ocean View Room"
                style="width: 100%; height: 100%; min-height: 450px; max-height: 530px; object-fit: cover; border-radius: 10px;">

            <!-- Right: 3x2 Info Cards -->
            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.2rem;">

                <!-- Card 1: Accommodations -->
                <div
                    style="background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); padding: 1.5rem; text-align: center;">
                    <h3 style="color: #007bff; margin: 0 0 0.5rem 0; font-size: 1.05rem;">Accommodations</h3>
                    <p style="color: #555; font-size: 0.88rem; margin: 0;">50 luxurious rooms including Deluxe Sea
                        View, Garden Suites, and Presidential Penthouses.</p>
                </div>

                <!-- Card 2: Dining -->
                <div
                    style="background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); padding: 1.5rem; text-align: center;">
                    <h3 style="color: #007bff; margin: 0 0 0.5rem 0; font-size: 1.05rem;">Dining</h3>
                    <p style="color: #555; font-size: 0.88rem; margin: 0;"><strong>The Blue Crab:</strong> Fine
                        dining seafood.<br><strong>Sunset Bar:</strong> Cocktails &amp; snacks.</p>
                </div>

                <!-- Card 3: Facilities -->
                <div
                    style="background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); padding: 1.5rem; text-align: center;">
                    <h3 style="color: #007bff; margin: 0 0 0.5rem 0; font-size: 1.05rem;">Facilities</h3>
                    <p style="color: #555; font-size: 0.88rem; margin: 0;">Infinity Pool &bull; Spa &amp; Wellness
                        Center &bull; Fitness Gym &bull; Conference Hall</p>
                </div>

                <!-- Card 4: Location -->
                <div
                    style="background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); padding: 1.5rem; text-align: center;">
                    <h3 style="color: #007bff; margin: 0 0 0.5rem 0; font-size: 1.05rem;">Location</h3>
                    <p style="color: #555; font-size: 0.88rem; margin: 0;">123 Beach Road, Galle, Sri Lanka.<br>10
                        minutes from the historic Galle Fort.</p>
                </div>

                <!-- Card 5: Contact Us -->
                <div
                    style="background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); padding: 1.5rem; text-align: center;">
                    <h3 style="color: #007bff; margin: 0 0 0.5rem 0; font-size: 1.05rem;">Contact Us</h3>
                    <p style="color: #555; font-size: 0.88rem; margin: 0;">
                        General: +94 11 222 3333<br>
                        Reservations: +94 11 222 4444<br>
                        info@oceanview.com
                    </p>
                </div>

                <!-- Card 6: Check-In / Out -->
                <div
                    style="background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); padding: 1.5rem; text-align: center;">
                    <h3 style="color: #007bff; margin: 0 0 0.5rem 0; font-size: 1.05rem;">Check-In / Out</h3>
                    <p style="color: #555; font-size: 0.88rem; margin: 0;">
                        Check-In: <strong>2:00 PM</strong><br>
                        Check-Out: <strong>12:00 PM</strong><br>
                        Early check-in on request.
                    </p>
                </div>

            </div><!-- end info cards grid -->
        </div><!-- end outer 2-col grid -->
    </div>

    <%@ include file="footer.jsp" %>