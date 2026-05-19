# Shoe Store E-Commerce Website

A comprehensive e-commerce platform for selling shoes, built with Java, Jakarta Servlets, and Hibernate. This project features a robust customer shopping experience and a full-featured admin dashboard for inventory and order management.

## 🚀 Technology Stack

- **Backend:** Java 23, Jakarta Servlet API 6.0
- **Persistence:** Hibernate ORM 6.4.4.Final, JPA
- **Database:** MySQL 8.2.0
- **Frontend:** JavaServer Pages (JSP), JSTL 3.0
- **Build Tool:** Maven 4.0.0
- **Server:** Apache Tomcat (recommended)

## ✨ Key Features

### User Interface
- **Home Page:** Featured products and categories.
- **Product Listing:** Filter by category/brand and search functionality.
- **Product Details:** View specifications and multiple product images.
- **Shopping Cart:** Add, update quantities, and remove items.
- **Checkout:** Secure order placement for registered users.
- **Account Management:** User registration, login, and order history tracking.

### Admin Dashboard
- **Product Management:** Full CRUD operations for shoes, including status toggles and detail editing.
- **Order Management:** View order details and update delivery status.
- **Data Overview:** Dashboard with key metrics.
- **Security:** Protected admin routes via Authorization Filters.

## 📁 Directory Structure

```text
src/main/java/com/student/project/
├── config/       # Hibernate utility and Security Filters
├── controller/   # Servlets for handling web requests
├── dao/          # Data Access Objects (Interfaces & Implementations)
├── model/        # Hibernate Entities (User, Product, Order, etc.)
└── service/      # Business logic layer
src/main/webapp/
├── views/        # JSP templates for User and Admin
└── WEB-INF/      # Configuration files
database/
└── schema.sql    # Database structure and seed data
```

## 🛠️ Setup & Installation

### 1. Prerequisites
- JDK 23 or higher
- MySQL Server 8.0+
- Maven 3.9+
- Apache Tomcat 10.1+

### 2. Database Setup
1. Create a MySQL database named `shoe_store_db`.
2. Execute the script located at `database/schema.sql` to create tables and insert initial data.

### 3. Configuration
Edit `src/main/resources/hibernate.cfg.xml` and update the database credentials:
```xml
<property name="hibernate.connection.username">your_username</property>
<property name="hibernate.connection.password">your_password</property>
```

### 4. Build and Run
1. Navigate to the project root directory.
2. Build the project using Maven:
   ```bash
   mvn clean package
   ```
3. Deploy the generated `.war` file in the `target/` directory to your Tomcat server.

## 📝 License

This project is for educational purposes as part of the PRJ321x course.