# Library Management System

A dynamic, web-based Library Management System designed for academic institutions to streamline book cataloging, inventory tracking, and student issue/return operations with real-time database updates.

Project members:
* [Harsh Agrawal]
* [Harsh Sachan]
* [Divyanka Prasad]
* [Ankita Rawat]
* [Divyanshu]

# Project Supervisor: [Respected Tejbahadur Sir]

## Features
* **Book Inventory Management:** Register, update, and categorize books with metadata (Title, Author, Genre, ISBN, Quantity).
* **Issue & Return Tracking:** Issue books to students with automatic stock decrements and return records with stock restoration.
* **Smart Search & Filter:** Instant search capabilities to check book availability by ID, Title, or Author.
* **Modern Interactive Dashboard:** Responsive UI featuring glassmorphism design, theme toggling, and interactive CSS animations.
* **Robust Error Handling & Connection Fallback:** Centralized JDBC connection management with automatic credential recovery.

## Tech Stack
* **Frontend:** HTML5, CSS3 (Glassmorphism, CSS Grid, Custom Animations), JavaScript
* **Backend:** Java (JDK 17+), JavaServer Pages (JSP), JavaBeans, JDBC API
* **Application Server:** Apache Tomcat 11.0
* **Database:** MySQL Server 8.0+
* **Driver:** MySQL Connector/J (Type-4 pure Java JDBC driver)

## Prerequisites
Before running the project, ensure you have the following installed:
* **Java Development Kit (JDK):** Version 17 or higher
* **Apache Tomcat:** Version 10.1 or 11.0
* **MySQL Server:** Version 8.0 or higher (or MySQL Workbench / XAMPP MySQL)
* **MySQL Connector/J:** `mysql-connector-j-*.jar` (already included inside `web/WEB-INF/lib/`)

## Installation & Setup

1. **Clone the repository:**
   ```bash
   git clone https://github.com/SyntaxHarsh/LibraryManagementSystem.git
   cd LibraryManagementSystem
   ```

2. **Configure the database:**
   * Open MySQL Workbench or MySQL Command Line Client.
   * Create the database and import the schema:
     ```sql
     CREATE DATABASE IF NOT EXISTS library_db;
     USE library_db;
     SOURCE database/schema.sql;
     ```
   * Ensure database credentials in `src/com/library/util/DBUtil.java` match your local MySQL username and password (default supports `root` / `admin` with auto-fallback).

3. **Deploy & Run the application on Tomcat:**
   * **Compile Java classes:**
     ```powershell
     javac -d web/WEB-INF/classes src/com/library/bean/*.java src/com/library/util/*.java
     ```
   * **Deploy to Tomcat:**
     Copy the contents of the `web/` directory into your Tomcat `webapps` folder under the name `LibraryManagementSystem`:
     ```text
     C:\Program Files\Apache Software Foundation\Tomcat 11.0\webapps\LibraryManagementSystem\
     ```
   * **Start Tomcat:**
     Run `bin/startup.bat` (or use the Tomcat Services manager).
   * **Access the App:**
     Open your browser and navigate to:
     ```text
     http://localhost:8080/LibraryManagementSystem/
     ```

## Usage
1. **Dashboard (`index.jsp`):** Overview of library metrics with quick navigation cards for each module.
2. **Add Book (`addBook.jsp`):** Fill out book details to insert a new title into the inventory.
3. **View Books (`viewBooks.jsp`):** View the complete list of available books in the library.
4. **Issue Book (`issueBook.jsp`):** Enter student ID and book ID to issue a book (automatically decreases available quantity).
5. **Return Book (`returnBook.jsp`):** Enter return details to close an active issue record and restore book quantity.
6. **Search (`searchBook.jsp`):** Real-time lookup of any book in the database.
