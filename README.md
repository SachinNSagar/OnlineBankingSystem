# NexaBank — Online Banking System
### Java + JDBC + MySQL Web Application

A full-featured, industry-grade Online Banking System built with:
- **Java EE** (Servlets + JSP + JSTL)
- **JDBC** for MySQL database connectivity
- **Maven** for build management
- **Apache Tomcat** as the deployment server

---

## Features

| Feature | Details |
|---|---|
| Authentication | Login, Register, Forgot Password, Reset Password |
| Security | BCrypt password hashing (12 rounds), session management |
| Role-Based Access | Admin and User roles with route protection |
| Dashboard | Summary stats, recent transactions, balances |
| Account Management | Checking, Savings, Loan, Credit — full CRUD |
| Transactions | Deposits, Withdrawals, Transfers, Payments with filtering |
| Transaction Filters | Type, status, date range, amount range, keyword search |
| Admin — User Mgmt | Create, edit, change status/role, delete users |
| Admin — Reports | System analytics: totals, net cash flow, breakdowns |
| PDF Generation | Bank statement PDF with iText (per account, per period) |
| Email Notifications | Welcome, transaction, and password-reset emails via JavaMail |
| Exception Handling | Full try/catch with user-friendly error messages |

---

## Requirements

- **Java** 11 or higher
- **Maven** 3.6+
- **Apache Tomcat** 9 or 10
- **MySQL** 5.7 or 8.x

---

## Setup Instructions

### 1. Create the Database

```bash
mysql -u root -p < sql/schema.sql
```

This creates the `nexabank` database with all tables and seed data.

### 2. Configure Database Connection

Open `src/main/java/com/nexabank/dao/DBConnection.java` and update:

```java
private static final String DB_URL      = "jdbc:mysql://localhost:3306/nexabank?useSSL=false&serverTimezone=UTC";
private static final String DB_USER     = "root";
private static final String DB_PASSWORD = "your_password_here";
```

### 3. Configure Email (Optional)

Open `src/main/java/com/nexabank/util/EmailUtil.java` and update the SMTP settings:

```java
private static final String FROM_EMAIL    = "your@gmail.com";
private static final String FROM_PASSWORD = "your_app_password";
```
> For Gmail, use an App Password (not your account password).

### 4. Build and Deploy

```bash
# Build the WAR file
mvn clean package

# The WAR will be at: target/nexabank.war
# Copy it to Tomcat's webapps folder:
cp target/nexabank.war /path/to/tomcat/webapps/
```

### 5. Run with Maven (Dev)

```bash
mvn tomcat7:run
```

Then open: **http://localhost:8080/nexabank**

---

## Default Credentials

| Role  | Username   | Password  |
|-------|-----------|-----------|
| Admin | `admin`   | `Admin@123` |
| User  | `john.doe` | `User@123` |

> Note: Passwords in the seed SQL are BCrypt hashes.  
> The seed data uses demonstration hashes — for production, hash fresh passwords using `PasswordUtil.hashPassword(...)`.

---

## Project Structure

```
src/main/
├── java/com/nexabank/
│   ├── model/          # User, Account, Transaction POJOs
│   ├── dao/            # DBConnection, UserDAO, AccountDAO, TransactionDAO
│   ├── servlet/        # All HTTP Servlets (Login, Register, Dashboard, etc.)
│   ├── filter/         # AuthFilter (session protection)
│   └── util/           # PasswordUtil, EmailUtil, PDFUtil
└── webapp/
    ├── WEB-INF/web.xml # Servlet + filter mappings
    ├── css/style.css   # Full custom stylesheet
    ├── js/main.js      # Frontend helpers (modals, alerts, etc.)
    ├── index.jsp       # Redirects to login
    └── jsp/
        ├── login.jsp
        ├── register.jsp
        ├── forgot-password.jsp
        ├── reset-password.jsp
        ├── dashboard.jsp
        ├── accounts.jsp
        ├── transactions.jsp
        ├── profile.jsp
        ├── include/     # sidebar.jsp, topbar.jsp
        └── admin/       # users.jsp, reports.jsp
sql/
└── schema.sql           # MySQL DDL + seed data
pom.xml                  # Maven dependencies
```

---

## URL Routes

| URL | Description |
|-----|-------------|
| `/nexabank/login` | Login page |
| `/nexabank/register` | Registration |
| `/nexabank/forgot-password` | Password recovery |
| `/nexabank/dashboard` | Dashboard (auth required) |
| `/nexabank/accounts` | Account management |
| `/nexabank/transactions` | Transaction history + create |
| `/nexabank/profile` | User profile + change password |
| `/nexabank/users` | User management (admin only) |
| `/nexabank/reports` | System reports (admin only) |
| `/nexabank/generate-pdf?accountId=X` | Download PDF statement |
| `/nexabank/logout` | Logout |

---

## Key Libraries (pom.xml)

| Library | Purpose |
|---------|---------|
| `mysql-connector-java` | JDBC driver for MySQL |
| `jbcrypt` | BCrypt password hashing |
| `itextpdf` | PDF statement generation |
| `javax.mail` | Email notifications |
| `gson` | JSON processing |
| `jstl` | JSP tag library |
