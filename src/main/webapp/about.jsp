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
        <h2 style="margin: 0 0 1.5rem 0; font-size: 1.4rem; color: #222;">About Ocean View Resort</h2>

        <!-- 2-column layout: Image Left, Info Cards Right -->
        <div style="display: grid; grid-template-columns: 46% 1fr; gap: 2rem; align-items: start;">

            <!-- Left: Resort Exterior Image -->
            <img src="images/resort_exterior.png" alt="Ocean View Resort at Sunset"
                style="width: 100%; height: 100%; min-height: 450px; max-height: 530px; object-fit: cover; border-radius: 10px;">

            <!-- Right: 3x2 Info Cards -->
            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.2rem;">

                <!-- Card 1: Our Story -->
                <div
                    style="background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); padding: 1.5rem; text-align: center;">
                    <h3 style="color: #007bff; margin: 0 0 0.5rem 0; font-size: 1.05rem;">Our Story</h3>
                    <p style="color: #555; font-size: 0.88rem; margin: 0;">Nestled on the pristine coast of Galle, Ocean
                        View Resort has been a sanctuary of luxury and tranquility since 2010.</p>
                </div>

                <!-- Card 2: Our Mission -->
                <div
                    style="background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); padding: 1.5rem; text-align: center;">
                    <h3 style="color: #007bff; margin: 0 0 0.5rem 0; font-size: 1.05rem;">Our Mission</h3>
                    <p style="color: #555; font-size: 0.88rem; margin: 0;">To deliver exceptional hospitality blending
                        modern luxury with the rich cultural heritage of Sri Lanka.</p>
                </div>

                <!-- Card 3: Our Vision -->
                <div
                    style="background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); padding: 1.5rem; text-align: center;">
                    <h3 style="color: #007bff; margin: 0 0 0.5rem 0; font-size: 1.05rem;">Our Vision</h3>
                    <p style="color: #555; font-size: 0.88rem; margin: 0;">To be Galle's premier beachside destination,
                        recognized for sustainable practices and world-class service.</p>
                </div>

                <!-- Card 4: Why Choose Us -->
                <div
                    style="background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); padding: 1.5rem; text-align: center;">
                    <h3 style="color: #007bff; margin: 0 0 0.5rem 0; font-size: 1.05rem;">Why Choose Us?</h3>
                    <p style="color: #555; font-size: 0.88rem; margin: 0;">Ocean views from every room &bull;
                        Award-winning seafood cuisine &bull; Private beach access &bull; 24/7 Concierge</p>
                </div>

                <!-- Card 5: Our Location -->
                <div
                    style="background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); padding: 1.5rem; text-align: center;">
                    <h3 style="color: #007bff; margin: 0 0 0.5rem 0; font-size: 1.05rem;">Our Location</h3>
                    <p style="color: #555; font-size: 0.88rem; margin: 0;">123 Beach Road, Galle, Sri Lanka. Steps from
                        the Indian Ocean and Galle's historic Dutch Fort.</p>
                </div>

                <!-- Card 6: Since 2010 -->
                <div
                    style="background: white; border-radius: 10px; box-shadow: 0 2px 10px rgba(0,0,0,0.08); padding: 1.5rem; text-align: center;">
                    <h3 style="color: #007bff; margin: 0 0 0.5rem 0; font-size: 1.05rem;">Since 2010</h3>
                    <p style="color: #555; font-size: 0.88rem; margin: 0;">Over 15 years of excellence. Thousands of
                        guests from around the world have called Ocean View Resort their home away from home.</p>
                </div>

            </div><!-- end info cards grid -->
        </div><!-- end outer 2-col grid -->
    </div>

    <%@ include file="footer.jsp" %>