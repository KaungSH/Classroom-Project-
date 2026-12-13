# Аудитория — Classroom Management System

**Аудитория** is a web-based classroom management application inspired by Google Classroom. It provides a platform where teachers and students can interact, manage classroom activities, share announcements, submit assignments, and track academic progress.

The application is built using Java web technologies with Spring MVC, JSP, Hibernate, and MySQL.

## Features

### User Accounts
- User registration and login.
- Email verification using OTP.
- Password reset through email verification.
- Remember-me functionality.
- User profile management.
- Profile picture uploads.
- Light and dark themes.

### Classroom Management
- Create and join classrooms.
- Classroom membership management.
- Support for different classroom roles:
  - Owner
  - Teacher
  - Student
- Manage classroom members.
- Suspend and ban members.
- Archive classrooms.
- Leave and rejoin classrooms.

### Assignments
- Create and manage assignments.
- Set assignment deadlines and maximum scores.
- Configure late submission permissions.
- Open and close assignments.
- Submit assignments.
- Review and grade student submissions.
- View submission history.
- Track assignment scores.

### Announcements
- Create and manage classroom announcements.
- Upload attachments.
- Edit and delete announcements.
- View announcement information.

### Trash Management
- View deleted assignments and announcements.
- Recover deleted items.
- Permanently delete items.

### Additional Features
- Assignment calendar.
- To-do assignments.
- Assignments awaiting review.
- Classroom member and score management.
- Role-based access control.

## Technologies Used

| Technology | Purpose |
|---|---|
| Java 17 | Main programming language |
| Spring MVC | Web application framework |
| Spring ORM | ORM integration |
| Hibernate ORM | Object-relational mapping |
| JPA 2.2 | Persistence API |
| MySQL 8 | Database |
| JSP | Server-side views |
| JSTL | JSP tag libraries |
| HTML5 | Page structure |
| CSS3 | Styling |
| JavaScript | Client-side interactions |
| Bootstrap | UI components and responsive design |
| Maven | Dependency and project management |
| Apache Tomcat 9 | Application server |
| JavaMail | Email delivery |
| JUnit | Unit testing |

## Project Requirements

Before running the application, make sure you have installed:

- JDK 17
- Apache Maven
- MySQL 8
- Apache Tomcat 9
- An IDE that supports Maven projects, such as Eclipse or IntelliJ IDEA

## Installation and Setup

### 1. Clone the Repository

```bash
git clone https://github.com/KaungSH/Classroom-Project-.git
```

Navigate to the project directory:

```bash
cd Classroom-Project-
```

### 2. Configure the Database

First, create the MySQL database:

```sql
CREATE DATABASE classroomdb2;
```

#### Import the Database Schema

The project includes a SQL schema file containing the database structure required by the application, including tables, relationships, views, and stored procedures.

To initialize the database:

1. Open MySQL Workbench and connect to your MySQL server.
2. Select **File → Open SQL Script**.
3. Browse to the project's `database/` directory and open `classroomdb2_schema.sql`.
4. Make sure the script targets the `classroomdb2` database.
5. Execute the SQL script using the lightning bolt button.
6. Refresh the **Schemas** panel and verify that the database objects have been created.

Alternatively, you can import the schema using MySQL Command Prompt:

```bash
mysql -u root -p classroomdb2 < database/classroomdb2_schema.sql
```

If the SQL file includes its own `CREATE DATABASE` and `USE` statements, you can execute it without specifying the database name:

```bash
mysql -u root -p < database/classroomdb2_schema.sql
```

**Note:** The schema file contains database definitions only. It does not include actual user accounts, classroom records, assignments, submissions, or other application data.

#### Configure the Database Connection

Configure your database connection using the database configuration in the project.

Update the connection details to match your local MySQL installation:

- Database URL
- Database username
- Database password

### 3. Configure Email Delivery

The application uses email delivery for account verification and password reset functionality.

Configure the following environment variables:

```text
MAIL_USERNAME=your_email@gmail.com
MAIL_PASSWORD=your_gmail_app_password
```

Use a Gmail App Password rather than your regular Gmail account password.

Keep your actual credentials private. Never commit them to GitHub.

### 4. Build the Project

Run Maven:

```bash
mvn clean package
```

The generated WAR file will be available inside:

```text
target/
```

### 5. Deploy to Apache Tomcat

Deploy the generated WAR file to your Tomcat 9 server.

Start Tomcat and access the application through your browser:

```text
http://localhost:8080/YOUR_CONTEXT_PATH/
```

The actual context path depends on your deployment configuration.

## Project Structure

The application follows a layered Spring MVC architecture.

```text
src/
├── main/
│   ├── java/
│   │   └── com/
│   │       └── classroom/
│   │           └── ksh/
│   │               ├── controller/
│   │               ├── service/
│   │               ├── repository/
│   │               ├── model/
│   │               ├── entity/
│   │               ├── config/
│   │               ├── interceptor/
│   │               ├── exception/
│   │               └── util/
│   │
│   ├── resources/
│   │
│   └── webapp/
│       ├── resources/
│       └── WEB-INF/
│           └── views/
│
└── test/
```

*The structure above illustrates the application's main architectural layers. Actual package and resource names may differ.*

## Security and Configuration Notes

- Do not commit database passwords, email credentials, or other secrets.
- Configure environment-specific settings on your own machine.
- Uploaded user files should be stored separately from publicly accessible application resources.
- Backend authorization checks are used to protect classroom operations and user-specific actions.

## Project Status

**Development status:** Initial development completed.

This project was developed as a practical Java web application project to apply concepts such as object-oriented programming, MVC architecture, database persistence, authentication, authorization, and web application development.

## License

This project is currently provided for educational and portfolio purposes.
