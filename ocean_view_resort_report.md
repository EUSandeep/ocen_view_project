# BS.C. (HONS) IN SOFTWARE ENGINEERING OFFERED BY CARDIFF METROPOLITAN UNIVERSITY

## ADVANCED PROGRAMING (CIS6003)

## INDIVIDUAL ASSIGNMENT

## [STUDENT NAME]

## [STUDENT ID]

## BATCH [BATCH NUMBER]

## [CAMPUS NAME]

---

### Cardiff Metropolitan University

### B.Sc. (Hons) in Software Engineering

### Assignment Cover Sheet

#### Student Details

- **Name**: Udith (Placeholder - Please Update)
- **Student ID**: [INSERT ID]
- **Scheduled unit details**
  - **Unit code**: CIS6003
  - **Unit title**: Advanced Programming
- **Unit enrolment details**
  - **Year**: 3
  - **Study period**: 2025/26
- **Lecturer**: [LECTURER NAME]
- **Mode of delivery**: Full Time

#### Assignment Details

- **Nature of the Assessment**: WRIT
- **Topic of the Case Study**: **Ocean View Resort Management System** is a computerized online (web-based) system designed to manage room reservations efficiently. The system automates the process of booking rooms, managing guest details, and generating financial reports, replacing inefficient manual methods.
- **Word count**: [WORD COUNT]
- **Due date / Time**: [DUE DATE]

---

### Acknowledgement

I would like to extend my heartfelt gratitude to my lecturer for the Advanced Programming module, for their invaluable guidance, continuous encouragement, and insightful feedback throughout the development of this assignment. Their expertise and support played a vital role in shaping the direction and quality of my work.

I am also deeply thankful to the campus management and academic staff for providing a supportive and resourceful learning environment, which greatly contributed to the successful completion of this project.

Finally, I wish to sincerely thank everyone who contributed, whether directly or indirectly including my friends, classmates, and family members. Their motivation, constructive feedback, and unwavering support meant a great deal to me and were instrumental in making this assignment a success.

---

### Executive Summary

The **Ocean View Resort Reservation System**, developed as part of the Advanced Programming module, is described in this report along with its design, development, and testing procedures. This web-based application streamlines the resort's room management and reservation processes. The project's objective was to use contemporary programming techniques and tools to create a workable and scalable solution.

UML diagrams—Use Case, Class, and Sequence—show the system's structure and functionality. The database structure, application flow, and architectural approach are explained in the system design section. The backend implementation uses **Java (Servlets)**, **JSP**, **Maven**, and **MySQL**, demonstrating a clear division of responsibilities and modular development techniques.

To guarantee system reliability, a thorough test plan covering various test cases and scenarios has been developed, following **Test-Driven Development (TDD)** concepts. The integrity of key modules, such as pricing calculations, was verified during development.

In conclusion, this assignment shows how sophisticated programming ideas may be used practically, resulting in a working and organized reservation system tailored to the operational requirements of a modern resort.

---

### Table of Contents

1. Introduction
2. TASK (A): Implementation of UML Diagrams
    1. Use Case Diagram
    2. Class Diagram
    3. Sequence Diagram
3. TASK (B): Development of the Ocean View Resort System
    1. Implementation of System Architecture
    2. Implementation of System Design (with Screenshots)
    3. Implementation of Database Management
    4. Tools and Technologies Used
4. TASK (C): Testing and TDD
    1. Rationale for TDD
    2. Test Plan – Backend Using TDD
    3. Test Plan – Frontend Verification
5. TASK (D): Git & GitHub Implementation
    1. Repository Overview
    2. Version Control Techniques
    3. Versioning History
6. Conclusion
7. References

---

### Introduction

A web-based program named the **Ocean View Resort Reservation System** was created to help Ocean View Resort with its operating issues. The resort's manual method of handling room reservations and guest details had grown ineffective and prone to errors. In order to update and automate the process while maintaining accuracy, security, and usability, this system was created and put into place.

The system offers an integrated platform for effectively managing room availability, guest registration, and billing. Using an intuitive interface, administrators can manage room data, view current reservations, and generate monthly income reports.

**The system's primary features include:**

- **User Authentication**: Secure access using valid credentials.
- **Room Management**: Viewing and managing room types and status.
- **Reservation Management**: CRUD operations for guest bookings.
- **Dynamic Pricing**: Calculation of total cost based on room rates and duration.
- **Income Reporting**: Generating monthly reports of total revenue.
- **Responsive UI**: Modern design for enhanced user experience.

The system is designed to be modular and maintainable using **Java Servlets**, **JSP**, **MySQL**, and the **Maven** project structure.

---

### TASK (A): Implementation of UML Diagrams

#### 1. Use Case Diagram

The Use Case diagram represents the functional requirements of the system, showing how the administrator interacts with various modules.

**Actor Functionalities - Admin:**

- **Login**: Authenticates admin access.
- **Manage Rooms**: View available rooms and their status.
- **Manage Reservations**: Add, View, Update, and Delete guest bookings.
- **Generate Reports**: View monthly income summaries.
- **Logout**: Securely end the session.

#### 2. Class Diagram

The Class Diagram models the static structure of the system, illustrating the relationship between core entities.

**Class Breakdown:**

- **User**: Represents administrative accounts (username, password, role).
- **Room**: Represents resort rooms (roomNumber, type, pricePerNight, status).
- **Reservation**: Represents guest bookings (guestName, address, contactNumber, checkIn, checkOut, totalCost, status).
- **DAO Classes (UserDAO, RoomDAO, ReservationDAO)**: Handle data persistence and retrieval.

#### 3. Sequence Diagram

The Sequence Diagram depicts the dynamic interactions between objects for a specific process, such as creating a reservation.

**Sequence Breakdown:**

1. **Login Phase**: User enters credentials -> System validates via UserDAO -> Access granted.
2. **Booking Phase**: Admin selects a room -> Enters guest details -> System calculates price -> ReservationDAO saves record -> Room status updated to 'Booked'.
3. **Reporting Phase**: Admin requests income report -> System calculates sums via ReportDAO -> Display data.

---

### TASK (B): Development of the Ocean View Resort System

#### 1. Implementation of System Architecture

The system follows a **3-Tier Architecture** model to ensure scalability and maintainability:

- **Presentation Tier**: Developed using JSP, HTML5, and Vanilla CSS for a premium look.
- **Application Tier**: Built with Java Servlets to handle business logic and request processing.
- **Data Tier**: Managed by a MySQL database accessed through the DAO layer.

#### 2. Implementation of System Design (Screenshots)

**2.1 Login Page**
The login page provides secure access to the management system.
![Login Page](file:///C:/Users/Udith/.gemini/antigravity/brain/4f0619d7-caa0-4d04-9015-6df29beb15d6/login_page_1772844450892.png)

**2.2 Admin Dashboard**
The dashboard serves as the central hub for navigating the system.
![Dashboard](file:///C:/Users/Udith/.gemini/antigravity/brain/4f0619d7-caa0-4d04-9015-6df29beb15d6/dashboard_page_1772844481215.png)

**2.3 Reservation Management**
This interface allows administrators to view all current bookings.
![Reservation List](file:///C:/Users/Udith/.gemini/antigravity/brain/4f0619d7-caa0-4d04-9015-6df29beb15d6/view_reservations_page_1772844503776.png)

**2.4 Add New Reservation**
Admins can easily add new guest details and book rooms.
![Add Reservation](file:///C:/Users/Udith/.gemini/antigravity/brain/4f0619d7-caa0-4d04-9015-6df29beb15d6/add_reservation_page_1772844512819.png)

**2.5 Income Report**
The system generates a summary of revenue for a selected month.
![Income Report](file:///C:/Users/Udith/.gemini/antigravity/brain/4f0619d7-caa0-4d04-9015-6df29beb15d6/income_report_page_1772844531405.png)

#### 3. Implementation of Database Management

The system uses **MySQL** for efficient data persistence.

**Database Structure:**

- `users`: username, password, role.
- `rooms`: room_number, type, price_per_night, status.
- `reservations`: guest_name, address, contact_number, check_in, check_out, total_cost, room_number.

**Data Integrity:** Foreign keys are used to link reservations to specific rooms, ensuring consistency.

#### 4. Tools and Technologies Used

- **IDE**: Apache NetBeans 20 / VS Code.
- **Language**: Java JDK 11.
- **Build Tool**: Maven.
- **Database**: MySQL 8.0.
- **Server**: Apache Tomcat 7 (via Maven plugin).
- **UI**: JSP, CSS3, JavaScript.

---

### TASK (C): Testing and TDD

#### 1. Rationale for TDD

Test-Driven Development (TDD) ensures that code meets requirements incrementally and reduces bugs. For this project, the `PricingCalculator` logic was developed using TDD.

#### 2. Test Plan – Backend Using TDD (Example)

| Test Case ID | Test Description | Input Data | Expected Output |
| :--- | :--- | :--- | :--- |
| TC01 | Cost Calculation: Before Implementation | Rate: 100, Days: 3 | Class Not Found / Fail |
| TC02 | Cost Calculation: After Implementation | Rate: 100, Days: 3 | 300.00 (Pass) |
| TC03 | Zero Days Check | Rate: 100, Days: 0 | 100.00 (Min Charge - Pass) |

#### 3. Test Plan – Frontend Verification

| Test Case ID | Description | Input | Expected Result |
| :--- | :--- | :--- | :--- |
| TC04 | Add Reservation | Valid Guest Data | Saved & Success Popup |
| TC05 | Login | Admin / Admin | Dashboard Access |
| TC06 | Empty Fields | Submit Empty Form | "Required" alerts |

---

### TASK (D): Git & GitHub Implementation

#### 1. repository Overview

The project is maintained on GitHub to ensure version control and collaboration transparency.

#### 2. Version Control Techniques

- **Commits**: Descriptive messages (e.g., "Implemented income report logic").
- **Staging**: `git add .` used to group changes.
- **GitHub Workflow**: Main branch strategy for incremental updates.

---

### Conclusion

The **Ocean View Resort Reservation System** successfully demonstrates the application of modern software engineering principles. By using a modular architecture with Java Servlets, JSP, and MySQL, the system provides a robust solution for resort management. The integration of TDD and version control ensures high code quality and maintainability.

---

### References

- Cardiff Metropolitan University, 2024. Advanced Programming Study Guide.
- Geeks for Geeks, 2025. Unified Modeling Language (UML) Overview.
- Oracle Docs, 2025. Java Servlet Technology.
