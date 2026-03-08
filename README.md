# Ocean View Resort Reservation System

A Java Servlet-based web application designed for managing hotel reservations, room availability, and generating monthly income reports.

## 🚀 Technologies Used

- **Backend:** Java 11, Jakarta Servlet API 6.0, Jakarta JSP API 3.1
- **Frontend:** HTML5, CSS3, JSP (JavaServer Pages), JSTL
- **Database:** MySQL 8.x
- **Server:** Apache Tomcat 10.1
- **Build Tool:** Maven 3+
- **IDE:** Apache NetBeans 20
- **Testing:** JUnit 5

## 📋 Prerequisites

Before running this project, ensure you have the following installed:

1. **Java Development Kit (JDK) 11**: Configured in your system's `JAVA_HOME`.
2. **XAMPP**: To run the MySQL database server and (optionally) Tomcat.
3. **Apache Tomcat 10.1**: For deploying the Jakarta EE web application.
4. **Apache NetBeans 20** (or any other modern IDE that supports Maven & Tomcat 10).

---

## ⚙️ Setup & Installation Instructions

### 1. Database Setup (MySQL via XAMPP)

1. Open your **XAMPP Control Panel**.
2. Start the **MySQL** module.
3. Access your database client (e.g., phpMyAdmin at `http://localhost/phpmyadmin`).
4. Execute the SQL script located in `src/main/resources/schema.sql`.
   - *This script automatically creates the `oceanview` database, the necessary tables (`users`, `rooms`, `reservations`), and populates them with default administrative data.*

**Default Admin Login:**

- **Username:** `admin`
- **Password:** `admin123`

### 2. Database Configuration

By default, the application connects to MySQL on `localhost:3306` with the user `root` and an empty password (the XAMPP default).
If you have a custom MySQL username or password, update the `DBConnection.java` file located at:
`src/main/java/com/oceanview/resort/util/DBConnection.java`

```java
private static final String USER = "your_username";
private static final String PASSWORD = "your_password";
```

### 3. Running the Project in Apache NetBeans 20

Since this project has been upgraded to the modern `jakarta.*` API, **it must be run on Tomcat 10+**.

1. **Open the Project:**
   Launch NetBeans, go to **File > Open Project...**, and select the `OceanViewResort` directory.
2. **Configure Tomcat 10:**
   - In the top menu, go to **Tools > Servers**.
   - Click **Add Server...** and select **Apache Tomcat or TomEE**.
   - Browse to your Tomcat 10 installation directory (e.g., `C:\xampp\tomcat`) and click Finish.
3. **Assign Server to Project:**
   - Right-click the project in the Projects pane (`Ocean View Resort Reservation System [main]`).
   - Select **Properties** > **Run**.
   - Set the **Server** dropdown to **Apache Tomcat or TomEE**.
   - Set the **Context Path** to `/oceanview`.
   - Click **OK**.
4. **Build and Deploy:**
   - Right-click the project and select **Clean and Build**.
   - Once the build succeeds, right-click the project and select **Run**.
   - NetBeans will launch Tomcat and automatically open the application in your web browser.

---

## 💻 How to Use the Application

1. **Login:** Once the app launches at `http://localhost:8080/oceanview`, enter the default admin credentials (`admin` / `admin123`) to access the dashboard.
2. **Dashboard:** The central hub where you can navigate to all management tools.
3. **View Rooms:** Check the status of all resort rooms (Available / Booked).
4. **Manage Reservations:**
   - **Add:** Create a new guest reservation by assigning them an available room and selecting check-in/checkout dates. The system automatically calculates the total cost.
   - **Edit:** Modify an existing reservation's dates or move the guest to a different room. The system will automatically recalculate the cost and update room availability.
   - **Delete:** Remove a reservation (e.g., upon checkout or cancellation), which automatically frees up the room.
5. **Income Report:** Generate a simulated financial report for a specific month and year based on completed reservations.

---

## 📂 Project Structure

- `pom.xml`: Maven dependencies and build configurations.
- `src/main/java/`: Java source code.
  - `dao/`: Data Access Objects (MySQL queries and connection mapping).
  - `model/`: Java Bean representations of database tables.
  - `servlet/`: Jakarta Servlets handling HTTP requests, routing, and business logic.
  - `util/`: Helper classes (e.g., Database Connection, Pricing Calculator).
- `src/main/webapp/`: Frontend structure (JSP pages, CSS, images).
- `src/test/`: JUnit test cases.
