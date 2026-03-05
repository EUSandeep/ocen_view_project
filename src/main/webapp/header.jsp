<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.oceanview.resort.model.User" %>
<%
    // Session check for all protected pages
    User currentUser = (User) session.getAttribute("user");
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>

<head>
    <title>Ocean View Resort</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
</head>

<body>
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