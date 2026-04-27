# Expense Management Web Application

This is a full-stack Java Web Application built using Servlets, JSP, MySQL, and JDBC. It follows the Model-View-Controller (MVC) architecture.

## Features

- **User Authentication**: Secure user registration, login, and logout. Passwords are encrypted using BCrypt. Password reset functionality is simulated.
- **Expense Tracking**: Add expenses with categories, amounts, dates, and descriptions. View all expenses in a table on the dashboard.
- **Budget Management**: Set and update monthly budgets for specific categories. The dashboard visually tracks spending against these budgets using progress bars.

## Tech Stack

- **Backend**: Java 11+, Java Servlets
- **Frontend**: JSP (JavaServer Pages), HTML5, CSS3
- **Database**: MySQL 8.0+
- **Dependency Management**: Maven

## Prerequisites

1.  **Java Development Kit (JDK)**: Ensure JDK 11 or higher is installed and the `JAVA_HOME` environment variable is set.
2.  **Apache Maven**: Ensure Maven is installed and added to your system's PATH.
3.  **MySQL Server**: A running instance of MySQL Server.
4.  **Servlet Container**: Apache Tomcat 9+ (or similar) to run the `.war` application.

## Setup Instructions

### 1. Database Setup

1.  Open your MySQL command-line client or a GUI tool (like MySQL Workbench).
2.  Execute the SQL script located at `src/main/resources/schema.sql` to create the database schema and tables.
    ```sql
    source path/to/expense-manager/src/main/resources/schema.sql;
    ```

### 2. Configure Database Connection

1.  Open the `src/main/java/com/expensemanager/util/DBConnection.java` file.
2.  Update the database connection constants to match your local MySQL configuration:
    ```java
    private static final String URL = "jdbc:mysql://localhost:3306/expense_manager";
    private static final String USER = "root"; // Replace with your MySQL username
    private static final String PASSWORD = "password"; // Replace with your MySQL password
    ```

### 3. Build the Project

1.  Open a terminal or command prompt and navigate to the root directory of this project (where the `pom.xml` file is located).
2.  Run the following Maven command to compile the code and build the deployable `.war` file:
    ```bash
    mvn clean package
    ```
    This will download the necessary dependencies (Servlet API, MySQL Connector, jBCrypt) and create an `expense-manager.war` file in the `target` directory.

### 4. Deploy and Run

1.  Copy the generated `expense-manager.war` file from the `target` directory into the `webapps` folder of your Tomcat installation.
2.  Start the Tomcat server (e.g., by running `startup.bat` or `startup.sh` in Tomcat's `bin` directory).
3.  Open your web browser and navigate to the application:
    `http://localhost:8080/expense-manager/`
