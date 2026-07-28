# Online Civic Portal - Online Complaint Management System (OCMS) Product - Java Spring Boot

A high-performance, enterprise-grade MVC web application designed for civic grievance filing and resolution monitoring. This project is converted from a MERN stack to a robust Java Spring Boot, JPA/Hibernate, MySQL, Spring Security, and JSP/JSTL stack.

---

## Technical Stack
- **Core Platform**: Java 17+
- **Framework**: Spring Boot 3.1.5 (Spring MVC, Web, Security, JPA/Hibernate, Validation)
- **Database Engine**: MySQL 8.x
- **Build System**: Apache Maven 3.8+
- **Frontend Architecture**: JSP (JavaServer Pages), JSTL, HTML5, CSS3 (Custom Styles), JavaScript (Vanilla/AJAX), Bootstrap 5, Chart.js
- **PDF Exporter Engine**: OpenPDF

---

## Folder Structure
```text
Online Complaint Management System/
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/
│       │       └── ocms/
│       │           ├── OcmsApplication.java (Starter Entry Point)
│       │           ├── config/
│       │           │   ├── SecurityConfig.java (Form Login, Remember-Me, Path Rules)
│       │           │   └── WebConfig.java (Interceptors, Upload Resource Mappings)
│       │           ├── controller/
│       │           │   ├── HomeController.java
│       │           │   ├── AuthController.java (AJAX OTP Recovery, Registration)
│       │           │   ├── UserController.java (Profile updates, Admin Citizen control)
│       │           │   ├── ComplaintController.java (Citizen Dashboard, Receipt Exporter)
│       │           │   ├── FeedbackController.java (Review logs)
│       │           │   ├── StatsController.java (Dashboard chart counters API)
│       │           │   └── CustomErrorController.java (403, 404, 500 router)
│       │           ├── service/
│       │           │   ├── UserService.java / UserServiceImpl.java
│       │           │   ├── ComplaintService.java / ComplaintServiceImpl.java
│       │           │   └── FeedbackService.java / FeedbackServiceImpl.java
│       │           ├── repository/
│       │           │   ├── UserRepository.java
│       │           │   ├── ComplaintRepository.java
│       │           │   └── FeedbackRepository.java
│       │           ├── entity/
│       │           │   ├── User.java
│       │           │   ├── Complaint.java
│       │           │   └── Feedback.java
│       │           ├── dto/
│       │           │   ├── UserDTO.java
│       │           │   ├── ComplaintDTO.java
│       │           │   └── FeedbackDTO.java
│       │           ├── exception/
│       │           │   ├── GlobalExceptionHandler.java (Size Limits & AJAX mappings)
│       │           │   └── ResourceNotFoundException.java
│       │           ├── interceptor/
│       │           │   └── LoginInterceptor.java (Request tracing and View decorators)
│       │           └── utility/
│       │               └── FileUtil.java (Secure UUID file saver & filter validation)
│       │
│       ├── resources/
│       │   └── application.properties (Core config copy)
│       │
│       └── webapp/
│           ├── WEB-INF/
│           │   └── views/
│           │       ├── home.jsp
│           │       ├── login.jsp
│           │       ├── user-dashboard.jsp
│           │       ├── register-complaint.jsp
│           │       ├── admin-dashboard.jsp
│           │       ├── profile.jsp
│           │       └── error/
│           │           ├── 403.jsp
│           │           ├── 404.jsp
│           │           └── 500.jsp
│           ├── css/
│           │   └── style.css (Custom styling sheet)
│           └── js/
│               └── main.js (Interactive validations, modal triggers, AJAX, charts)
│
├── pom.xml (Maven dependencies build)
├── README.md (This document)
├── database.sql (MySQL schemas and seed records)
└── application.properties (Configuration reference)
```

---

## Installation & Setup Instructions

### 1. Database Setup (MySQL)
1. Launch your MySQL Command Line or DB Client (such as MySQL Workbench, DBeaver, or phpMyAdmin).
2. Create the target schema and import the provided definitions and seed records:
   ```sql
   SOURCE d:/SEM 2/Front-end Programs/mini-project/Online Complaint Management System/database.sql;
   ```
   *Alternatively, copy the contents of `database.sql` and run them inside your SQL console panel.*

### 2. Properties Adjustment
Check the datasource username and password configuration inside `application.properties` to ensure it matches your local MySQL server parameters:
```properties
spring.datasource.url=jdbc:mysql://localhost:3306/ocms_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC
spring.datasource.username=root
spring.datasource.password=root
```

### 3. Compilation & Packaging
Open your command terminal at the root project directory `Online Complaint Management System` and run the build:
```bash
mvn clean install
```
This triggers compilation, dependency resolution, validation checks, and packages the application.

### 4. Running the Application
Execute the Spring Boot starter command:
```bash
mvn spring-boot:run
```
The server will initialize on port **`8080`**. Open your browser and navigate to:
[http://localhost:8080](http://localhost:8080)

---

## Default Access Credentials

For test verification, use these credentials pre-loaded via the SQL seeding scripts:

### 1. System Administrator Access
- **Username / Email**: `admin` or `admin@pmc.bihar.gov.in`
- **Password**: `Admin@123`
- **Assigned Role**: `ROLE_ADMIN`

### 2. Citizen Access
- **Username / Email**: `ashu` or `ashu@gmail.com`
- **Password**: `Test@123`
- **Assigned Role**: `ROLE_USER`
