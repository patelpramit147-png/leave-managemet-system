# Leave Management System

A web-based application for managing employee leave requests built with Java, Hibernate, and Servlets.

## Features

- Employee registration and login
- Apply for leave
- Admin approval/rejection of leave requests
- Dashboard for viewing leave status

## Technologies Used

- Java
- Hibernate ORM
- MySQL Database
- Servlets and JSP
- Maven for build management
- Tomcat for deployment

## Setup Instructions

1. Clone the repository:
   ```
   git clone https://github.com/patelpramit147-png/leave-managemet-system.git
   ```

2. Configure the database:
   - Create a MySQL database named `leave_management`
   - Update the database connection details in `src/main/resources/hibernate.cfg.xml` (this file is excluded for security reasons)

3. Build the project using Maven:
   ```
   mvn clean install
   ```

4. Deploy to Tomcat or your preferred servlet container.

## Usage

- Access the application via your web browser.
- Register as an employee or login as admin.

## Contributing

Feel free to fork and contribute to the project.

## License

This project is open-source.
