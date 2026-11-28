# Library Management System (JSP + MySQL)

A complete JSP web application implementing **Group 2 – Library Management System** using JSP Directives, JavaBeans, Scriptlets/Expressions, JDBC, and Apache Tomcat.

---

## Project Structure in VS Code

```text
LibraryManagementSystem/
├── database/
│   └── schema.sql            # Database schema & sample records
├── src/
│   └── com/library/
│       ├── bean/
│       │   ├── Book.java     # JavaBean for Book entity
│       │   └── Issue.java    # JavaBean for Issue/Return records
│       └── util/
│           └── DBUtil.java   # Centralized JDBC connection manager
├── web/
│   ├── css/
│   │   └── style.css         # Modern styling & responsive layout
│   ├── includes/
│   │   ├── header.jsp        # Shared navigation bar
│   │   └── footer.jsp        # Shared footer
│   ├── WEB-INF/
│   │   ├── web.xml           # Servlet/JSP deployment descriptor
│   │   ├── lib/              # Put mysql-connector-j-*.jar here
│   │   └── classes/          # Compiled .class files
│   ├── index.jsp             # [Module 1] Dashboard / Home page
│   ├── addBook.jsp           # [Module 2] Add book form & insert logic
│   ├── viewBooks.jsp         # [Module 3] Display all book records
│   ├── searchBook.jsp        # [Module 4] Search books by ID or Name
│   ├── issueBook.jsp         # [Module 5] Issue book form & quantity decrement
│   ├── returnBook.jsp        # [Module 6] Return book form & quantity increment
│   └── error.jsp             # Centralized error handler
```

---

## How to Open in VS Code

1. Launch **Visual Studio Code**.
2. Click **File** > **Open Folder...** (or press `Ctrl + K, Ctrl + O`).
3. Select the `LibraryManagementSystem` folder located in your `Downloads` directory.
4. Press `Ctrl + Shift + E` to open the **Explorer Sidebar** on the left.
5. You will see each code file organized neatly by category!

---

## Database Setup

1. Open your MySQL client (e.g. MySQL Workbench, phpMyAdmin, or command-line client).
2. Execute the script inside `database/schema.sql`:
   ```sql
   source .../LibraryManagementSystem/database/schema.sql;
   ```
3. Update `src/com/library/util/DBUtil.java` with your MySQL password if it differs from `root`.

---

## Compiling Java Files

Run the following command from the project root:
```powershell
javac -d web/WEB-INF/classes src/com/library/bean/*.java src/com/library/util/*.java
```

---

## Running on Apache Tomcat

1. Download `mysql-connector-j-8.x.x.jar` and place it in `web/WEB-INF/lib/` (and Tomcat's `lib/` folder).
2. Copy the `web/` folder to Tomcat's `webapps/` folder as `LibraryManagementSystem`:
   ```text
   apache-tomcat/webapps/LibraryManagementSystem/
   ```
3. Start Tomcat (`bin/startup.bat`).
4. Open your browser and navigate to:
   ```text
   http://localhost:8080/LibraryManagementSystem/
   ```
