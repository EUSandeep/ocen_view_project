<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <!DOCTYPE html>
    <html>

    <head>
        <title>Login - Ocean View Resort</title>
        <link rel="stylesheet" type="text/css" href="css/style.css">
    </head>

    <body>
        <div class="login-container container">
            <h2>Ocean View Resort</h2>
            <h3>Staff Login</h3>

            <% String errorMessage=(String) request.getAttribute("errorMessage"); if (errorMessage !=null) { %>
                <div class="error-message">
                    <%= errorMessage %>
                </div>
                <% } %>

                    <div id="toast-container"></div>
                    <script>
                        function showToast(message, type = 'success') {
                            const container = document.getElementById('toast-container');
                            const toast = document.createElement('div');
                            toast.className = 'toast ' + type;
                            toast.innerHTML = '<span>' + message + '</span>';
                            container.appendChild(toast);

                            setTimeout(() => toast.classList.add('show'), 100);

                            setTimeout(() => {
                                toast.classList.remove('show');
                                setTimeout(() => toast.remove(), 500);
                            }, 4000);
                        }

                        window.onload = function () {
                            const urlParams = new URLSearchParams(window.location.search);
                            const status = urlParams.get('status');
                            const msg = urlParams.get('msg');

                            if (status === 'success') {
                                showToast(msg || 'Action completed successfully!');
                            } else if (status === 'error') {
                                showToast(msg || 'An error occurred.', 'error');
                            }
                        };
                    </script>

                    <form action="login" method="post">
                        <div class="form-group">
                            <label for="username">Username</label>
                            <input type="text" id="username" name="username" required>
                        </div>
                        <div class="form-group">
                            <label for="password">Password</label>
                            <input type="password" id="password" name="password" required>
                        </div>
                        <button type="submit" class="btn">Login</button>
                    </form>
        </div>

        <footer>
            <p>&copy; 2026 Ocean View Resort. All Rights Reserved.</p>
        </footer>
    </body>

    </html>