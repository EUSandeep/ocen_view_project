# Ocean View Resort Reservation System

A Java Servlet-based web application for managing hotel reservations, room availability, and monthly income reports.

## Features

- **User Authentication**: Secure login for staff.
- **Dashboard**: Central hub for all operations.
- **Reservation Management**: Add new bookings, view reservation details.
- **Room Management**: Check available and reserved rooms.
- **Financial Reports**: Calculate monthly income.
- **Billing**: Simulate sending bills to customers (SMS/Email simulation).
- **Info Pages**: Help, About Us, Resort Details.

## Setup Instructions

### 1. Database Setup

1. Ensure you have **MySQL** installed (e.g., via XAMPP).
2. Open your database client (phpMyAdmin, MySQL Workbench, etc.).
3. Create a new database named `oceanview` (or run the script below which does it).
4. Import the schema from: `src/main/resources/schema.sql`.
   - This script creates the `users`, `rooms`, `reservations` tables and inserts default data.
   - **Default Admin Credentials**:
     - Username: `admin`
     - Password: `admin123`

### 2. Database Configuration

If your MySQL password is not empty (default for XAMPP is empty), update `src/main/java/com/oceanview/resort/util/DBConnection.java`:

```java
private static final String PASSWORD = "your_password";
```

### 3. Build and Run

This is a Maven project.

**Using Command Line:**

```bash
mvn clean install
```

This will generate a `.war` file in the `target` directory. Deploy this WAR file to your Tomcat `webapps` folder.

**Using IDE (Eclipse/IntelliJ):**

1. Import the project as a **Maven Project**.
2. Add a Run Configuration for **Tomcat Server**.
3. Add the `oceanview-resort:war exploded` artifact to the deployment.
4. Run the server.

### 4. Accessing the Application

Open your browser and navigate to:
[http://localhost:8080/oceanview/](http://localhost:8080/oceanview/)

## Project Structure

- `src/main/java`: Backend logic (Servlets, Models, DAOs).
- `src/main/webapp`: Frontend pages (JSP, CSS).
- `src/main/resources`: SQL setup scripts.
