<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ page import="com.oceanview.resort.model.User" %>
        <% /* Session check for all protected pages */ User currentUser=(User) session.getAttribute("user"); if
            (currentUser==null) { response.sendRedirect("login.jsp"); return; } %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Ocean View Resort</title>
                <link rel="stylesheet" type="text/css" href="css/style.css">
            </head>

            <body>
                <div id="toast-container"></div>
                <script>
                    function showToast(message, type = 'success') {
                        const container = document.getElementById('toast-container');
                        if (!container) return;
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
                <header>
                    <h1>Ocean View Resort Management</h1>
                    <nav>
                        <ul>
                            <li><a href="dashboard.jsp">Dashboard</a></li>
                            <li><a href="resort_details.jsp">Resort Details</a></li>
                            <li><a href="about.jsp">About Us</a></li>
                            <li><a href="logout">Logout (<%= currentUser.getUsername() %>)</a></li>
                        </ul>
                    </nav>
                </header>