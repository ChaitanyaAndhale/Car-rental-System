# 🚗 Car Rental System

A full-stack Car Rental Management System built with Spring Boot backend and HTML/CSS/Bootstrap frontend.

## 👨‍💻 Author
**Chaitanya Andhale**

## 📋 Table of Contents
- [Features](#features)
- [Technologies Used](#technologies-used)
- [Prerequisites](#prerequisites)
- [Installation & Setup](#installation--setup)
- [Database Configuration](#database-configuration)
- [Running the Application](#running-the-application)
- [Project Structure](#project-structure)
- [API Endpoints](#api-endpoints)
- [Screenshots](#screenshots)
- [Contributing](#contributing)
- [License](#license)

## ✨ Features

- 🔐 **User Authentication & Authorization**
  - Admin, Customer, and Driver role-based access
  - Secure login system with JWT tokens
  
- 🚙 **Car Management**
  - Add, update, delete, and view cars
  - Car inventory tracking
  - Vehicle type categorization
  
- 📅 **Reservation System**
  - Book cars with pickup/drop-off locations
  - Date-based availability checking
  - Rental history tracking
  
- 👥 **User Management**
  - Customer registration with document upload
  - Driver management
  - Admin dashboard
  
- 📱 **Responsive Design**
  - Mobile-friendly interface
  - Bootstrap 5 integration
  - Modern and clean UI

## 🛠️ Technologies Used

### Backend
- **Java 8+**
- **Spring Framework**
  - Spring Boot
  - Spring Data JPA
  - Spring Security
  - Spring MVC
- **Hibernate ORM**
- **MySQL Database**
- **Maven** (Dependency Management)
- **JSON Web Tokens (JWT)** for authentication
- **Lombok** (Code generation)
- **ModelMapper** (Object mapping)

### Frontend
- **HTML5**
- **CSS3**
- **Bootstrap 5**
- **JavaScript**
- **jQuery**

## 📦 Prerequisites

Before you begin, ensure you have the following installed:

- ☕ **Java Development Kit (JDK) 8 or higher**
  - [Download JDK](https://www.oracle.com/java/technologies/downloads/)
  
- 🔧 **Apache Maven 3.6+**
  - [Download Maven](https://maven.apache.org/download.cgi)
  
- 🗄️ **MySQL 8.0+**
  - [Download MySQL](https://dev.mysql.com/downloads/mysql/)
  
- 💻 **IDE (Optional but recommended)**
  - IntelliJ IDEA / Eclipse / VS Code
  
- 🌐 **Web Browser**
  - Chrome, Firefox, Edge, or Safari

## 🚀 Installation & Setup

### 1. Clone the Repository

```bash
git clone https://github.com/ChaitanyaAndhale/Car-rental-System.git
cd Car-rental-System
```

### 2. Database Configuration

#### Create MySQL Database

```sql
CREATE DATABASE carRental;
```

**Note:** The application will automatically create tables on first run using Hibernate.

#### Update Database Credentials

Navigate to `Back_End/src/main/resources/properties.properties` and update:

```properties
pro.entity=lk.ijse.spring.entity
pro.driver=com.mysql.jdbc.Driver
pro.url=jdbc:mysql://localhost:3306/carRental?createDatabaseIfNotExist=true
pro.username=root
pro.password=YOUR_MYSQL_PASSWORD
pro.dial=org.hibernate.dialect.MySQL8Dialect
```

**⚠️ Important:** Replace `YOUR_MYSQL_PASSWORD` with your actual MySQL password.

### 3. Build the Backend

```bash
cd Back_End
mvn clean install
```

This will:
- Download all dependencies
- Compile the project
- Run tests (if any)
- Create a WAR file in the `target` directory

### 4. Deploy the Application

#### Option A: Using Tomcat Server

1. Copy the generated WAR file from `Back_End/target/Back_End-1.0.0.war`
2. Paste it into your Tomcat `webapps` directory
3. Start Tomcat server
4. Access the application at: `http://localhost:8080/Back_End-1.0.0/`

#### Option B: Using Maven Tomcat Plugin

Add this plugin to your `pom.xml` (if not already present):

```xml
<plugin>
    <groupId>org.apache.tomcat.maven</groupId>
    <artifactId>tomcat7-maven-plugin</artifactId>
    <version>2.2</version>
    <configuration>
        <port>8080</port>
        <path>/</path>
    </configuration>
</plugin>
```

Then run:
```bash
mvn tomcat7:run
```

### 5. Open the Frontend

1. Navigate to the `Front_End` directory
2. Open `index.html` in your web browser
3. Or use a local server:
   ```bash
   # Using Python
   python -m http.server 8000
   
   # Using Node.js (http-server)
   npx http-server -p 8000
   ```

## 📁 Project Structure

```
Car-Rental-System/
├── Back_End/
│   ├── src/
│   │   ├── main/
│   │   │   ├── java/
│   │   │   │   └── lk/ijse/spring/
│   │   │   │       ├── advisor/        # Exception handlers
│   │   │   │       ├── config/         # Spring configurations
│   │   │   │       ├── controller/     # REST controllers
│   │   │   │       ├── dto/            # Data Transfer Objects
│   │   │   │       ├── entity/         # JPA entities
│   │   │   │       ├── repo/           # Repositories
│   │   │   │       ├── service/        # Service layer
│   │   │   │       └── util/           # Utility classes
│   │   │   └── resources/
│   │   │       └── properties.properties
│   │   └── test/
│   └── pom.xml
├── Front_End/
│   ├── assets/
│   │   ├── bootstrap/
│   │   ├── css/
│   │   ├── img/
│   │   └── controller/
│   └── index.html
├── .gitignore
├── README.md
└── OWNERSHIP_UPDATE_SUMMARY.md
```

## 🔌 API Endpoints

### Authentication
- `POST /login` - User login

### Admin
- `POST /admin` - Create admin

### Customer
- `POST /customer` - Register customer
- `GET /customer` - Get all customers
- `PUT /customer` - Update customer
- `DELETE /customer/{id}` - Delete customer

### Car
- `POST /car` - Add new car
- `GET /car` - Get all cars
- `PUT /car` - Update car
- `DELETE /car/{id}` - Delete car

### Driver
- `POST /driver` - Add driver
- `GET /driver` - Get all drivers
- `PUT /driver` - Update driver
- `DELETE /driver/{id}` - Delete driver

### Rent
- `POST /rent` - Create rental
- `GET /rent` - Get all rentals
- `PUT /rent` - Update rental

### Return
- `POST /return` - Process return
- `GET /return` - Get all returns

## 📸 Screenshots

*Add screenshots of your application here*

## 🔒 Security Notes

1. **Never commit sensitive credentials** to GitHub
2. Use environment variables for production deployments
3. Change default passwords before deploying to production
4. Enable HTTPS in production environments
5. Implement rate limiting for API endpoints

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a new branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 📧 Contact

**Chaitanya Andhale**
- GitHub: [@ChaitanyaAndhale](https://github.com/ChaitanyaAndhale)
- Project Link: [https://github.com/ChaitanyaAndhale/Car-rental-System](https://github.com/ChaitanyaAndhale/Car-rental-System)

## 🙏 Acknowledgments

- Spring Framework Documentation
- Bootstrap Documentation
- MySQL Documentation
- Stack Overflow Community

---

⭐ **If you find this project useful, please consider giving it a star!** ⭐
