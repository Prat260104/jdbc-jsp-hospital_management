# Hospital Management System

A comprehensive web-based Hospital Management System built with **JSP**, **Servlets**, and **JDBC** for managing doctors, patients, appointments, and hospital departments.

## 🌟 Features

### Admin Module
- **Dashboard** with real-time statistics
- **Doctor Management** - Add, edit, delete, and view doctors
- **Patient Management** - Manage patient records
- **Appointment Management** - View and manage all appointments
- **Department Management** - Organize hospital departments

### Doctor Module
- View assigned patients
- Manage appointment schedule
- Update appointment status

### Patient Module
- Register and create account
- Book appointments with doctors
- View appointment history
- Update personal information

## 🛠️ Technology Stack

- **Frontend**: JSP, HTML5, CSS3, JavaScript
- **Backend**: Java Servlets
- **Database**: MySQL
- **Build Tool**: Maven
- **Server**: Apache Tomcat

## 📋 Prerequisites

Before running this project, ensure you have the following installed:

- **Java JDK 11** or higher
- **Apache Maven 3.6+**
- **MySQL 8.0+**
- **Apache Tomcat 9.0+** (or use Maven Tomcat plugin)

## 🚀 Installation & Setup

### 1. Clone the Repository

```bash
cd /Users/prateekrai/Desktop/jsp+jdbc
```

### 2. Database Setup

**Create the database:**

```bash
mysql -u root -p
```

```sql
CREATE DATABASE hospital_db;
exit;
```

**Import the schema:**

```bash
mysql -u root -p hospital_db < database/schema.sql
```

### 3. Configure Database Connection

Edit `src/main/resources/db.properties` and update with your MySQL credentials:

```properties
db.driver=com.mysql.cj.jdbc.Driver
db.url=jdbc:mysql://localhost:3306/hospital_db?useSSL=false&serverTimezone=UTC
db.username=root
db.password=your_password
```

### 4. Build the Project

```bash
mvn clean package
```

### 5. Run the Application

**Option 1: Using Maven Tomcat Plugin**

```bash
mvn tomcat7:run
```

**Option 2: Deploy to Tomcat**

1. Copy the generated WAR file from `target/hospital-management.war`
2. Place it in your Tomcat `webapps` directory
3. Start Tomcat server

### 6. Access the Application

Open your browser and navigate to:

```
http://localhost:8080/hospital-management
```

## 👤 Default Login Credentials

### Admin
- **Username**: `admin`
- **Password**: `admin123`

### Doctor
- **Username**: `doctor1`
- **Password**: `doctor123`

### Patient
- **Username**: `patient1`
- **Password**: `patient123`

## 📁 Project Structure

```
hospital-management-system/
├── src/
│   ├── main/
│   │   ├── java/com/hospital/
│   │   │   ├── model/          # Entity classes
│   │   │   ├── dao/            # Data Access Objects
│   │   │   ├── servlet/        # Servlet controllers
│   │   │   └── util/           # Utility classes
│   │   ├── webapp/
│   │   │   ├── WEB-INF/
│   │   │   │   └── web.xml     # Deployment descriptor
│   │   │   ├── css/            # Stylesheets
│   │   │   ├── admin/          # Admin JSP pages
│   │   │   ├── doctor/         # Doctor JSP pages
│   │   │   ├── patient/        # Patient JSP pages
│   │   │   ├── index.jsp       # Login page
│   │   │   └── register.jsp    # Registration page
│   │   └── resources/
│   │       └── db.properties   # Database configuration
├── database/
│   └── schema.sql              # Database schema
├── pom.xml                     # Maven configuration
└── README.md
```

## 🗄️ Database Schema

The system uses the following main tables:

- **users** - User authentication and roles
- **doctors** - Doctor information
- **patients** - Patient records
- **appointments** - Appointment scheduling
- **departments** - Hospital departments

## 🎨 Features Highlights

### Modern UI/UX
- Responsive design that works on all devices
- Modern color palette with gradient effects
- Smooth animations and transitions
- Glassmorphism effects
- Card-based layout

### Security
- Session-based authentication
- Role-based access control
- SQL injection prevention using PreparedStatements

### Database Operations
- Complete CRUD operations for all entities
- Transaction management
- Connection pooling
- Efficient query optimization

## 🔧 Development

### Adding New Features

1. **Model Layer**: Create entity classes in `com.hospital.model`
2. **DAO Layer**: Implement database operations in `com.hospital.dao`
3. **Servlet Layer**: Create controllers in `com.hospital.servlet`
4. **View Layer**: Add JSP pages in appropriate directories

### Building for Production

```bash
mvn clean package -Pprod
```

## 📝 License

This project is created for educational purposes.

## 👨‍💻 Author

Created as a demonstration of JSP + JDBC web application development.

## 🤝 Contributing

Contributions, issues, and feature requests are welcome!

## 📞 Support

For support, please create an issue in the repository.

---

**Happy Coding! 🚀**
