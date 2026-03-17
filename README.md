# JWT Authentication with Spring Boot

This project demonstrates JWT (JSON Web Token) authentication implementation using Spring Boot framework. The system supports user login, session management, and generates JWT tokens for authenticated sessions.

## 🚀 Features

- **JWT Authentication**: Secure token-based authentication
- **User Management**: User registration and login functionality
- **Protected Routes**: Role-based access control for protected endpoints
- **Token Validation**: Automatic JWT token validation and refresh
- **Security Configuration**: Comprehensive Spring Security setup
- **H2 Database**: In-memory database for user storage
- **Postman Ready**: Easy testing with Postman collections

## 📋 Prerequisites

- Java 17 or higher
- Maven 3.6 or higher
- Postman (for API testing)

## 🛠️ Technologies Used

- **Spring Boot 3.2.5**
- **Spring Security 6**
- **Spring Data JPA**
- **JWT (JSON Web Token)**
- **H2 Database**
- **Maven**

## 📁 Project Structure

```
src/
├── main/
│   ├── java/com/example/jwtauth/
│   │   ├── config/
│   │   │   └── SecurityConfig.java          # Security configuration
│   │   ├── controller/
│   │   │   ├── AuthController.java          # Authentication endpoints
│   │   │   └── ProtectedController.java     # Protected endpoints
│   │   ├── dto/
│   │   │   ├── LoginRequest.java            # Login request DTO
│   │   │   └── LoginResponse.java           # Login response DTO
│   │   ├── model/
│   │   │   └── User.java                    # User entity
│   │   ├── repository/
│   │   │   └── UserRepository.java          # User repository
│   │   ├── security/
│   │   │   ├── JwtAuthenticationEntryPoint.java
│   │   │   └── JwtAuthenticationFilter.java
│   │   ├── service/
│   │   │   └── CustomUserDetailsService.java
│   │   ├── util/
│   │   │   └── JwtUtil.java                 # JWT utility functions
│   │   └── JwtAuthApplication.java          # Main application class
│   └── resources/
│       ├── application.properties           # Application configuration
│       └── data.sql                         # Sample data
└── test/
    └── java/com/example/jwtauth/
```

## 🚀 Quick Start

1. **Clone the repository**:
   ```bash
   git clone <repository-url>
   cd jwt-auth
   ```

2. **Build and run the application**:
   ```bash
   mvn clean install
   mvn spring-boot:run
   ```

3. **Access the application**:
   - Base URL: `http://localhost:8080`
   - H2 Console: `http://localhost:8080/h2-console`

## 📊 API Endpoints

### Authentication Endpoints

| Method | Endpoint | Description | Access |
|--------|----------|-------------|--------|
| POST | `/api/auth/login` | User login and JWT token generation | Public |
| POST | `/api/auth/register` | User registration | Public |
| GET | `/api/auth/profile` | Get user profile | Authenticated |

### Public Endpoints

| Method | Endpoint | Description | Access |
|--------|----------|-------------|--------|
| GET | `/api/public/hello` | Public greeting endpoint | Public |

### Protected Endpoints

| Method | Endpoint | Description | Access |
|--------|----------|-------------|--------|
| GET | `/api/protected/hello` | Protected greeting endpoint | Authenticated |
| GET | `/api/admin/dashboard` | Admin dashboard | Admin only |
| GET | `/api/user/profile` | User profile information | Authenticated |
| POST | `/api/protected/data` | Protected data endpoint | Authenticated |

## 🔐 Postman Testing Guide

### 1. Login Request

**Request:**
- **Method**: POST
- **URL**: `http://localhost:8080/api/auth/login`
- **Headers**: `Content-Type: application/json`
- **Body** (raw JSON):
  ```json
  {
    "username": "user123",
    "password": "password123"
  }
  ```

**Expected Response:**
```json
{
  "token": "eyJhbGciOiJIUzI1NiJ9.eyJzdWIiOiJ1c2VyMTIzIiwiaWF0IjoxNjE2MjM5MDIyLCJleHAiOjE2MTYzMjU0MjJ9...",
  "type": "Bearer",
  "username": "user123",
  "role": "USER"
}
```

### 2. Access Protected Route

**Request:**
- **Method**: GET
- **URL**: `http://localhost:8080/api/protected/hello`
- **Headers**: 
  - `Authorization: Bearer <your_jwt_token_here>`

**Expected Response:**
```json
{
  "message": "Hello from protected endpoint!",
  "status": "accessible with valid JWT token",
  "user": "user123",
  "authorities": [
    {
      "authority": "ROLE_USER"
    }
  ]
}
```

### 3. Admin Dashboard (Admin User)

**Login as Admin:**
- **Method**: POST
- **URL**: `http://localhost:8080/api/auth/login`
- **Body**:
  ```json
  {
    "username": "admin",
    "password": "admin123"
  }
  ```

**Access Admin Dashboard:**
- **Method**: GET
- **URL**: `http://localhost:8080/api/admin/dashboard`
- **Headers**: `Authorization: Bearer <admin_jwt_token>`

### 4. User Registration

**Request:**
- **Method**: POST
- **URL**: `http://localhost:8080/api/auth/register`
- **Body**:
  ```json
  {
    "username": "newuser",
    "password": "newpassword"
  }
  ```

## 📸 Required Screenshots for Submission

### Screenshot 1: Successful Login Request
- Show the POST request to `/api/auth/login`
- Include the request body with username and password
- Display the successful response with JWT token

### Screenshot 2: Access Protected Route
- Show the GET request to `/api/protected/hello`
- Include the Authorization header with Bearer token
- Display the successful response with user information

### Screenshot 3: Token Validation/Invalidation (Optional)
- Show access attempt without token or with invalid token
- Display the 401 Unauthorized response
- Or show logout functionality if implemented

## 🔧 Configuration

### JWT Configuration
```properties
jwt.secret=mySecretKeyForJWTAuthenticationThatShouldBeLongEnough
jwt.expiration=86400000  # 24 hours in milliseconds
```

### Database Configuration
```properties
spring.datasource.url=jdbc:h2:mem:testdb
spring.datasource.username=sa
spring.datasource.password=password
```

## 🧪 Test Users

The application comes with pre-configured test users:

| Username | Password | Role |
|----------|----------|------|
| user123 | password123 | USER |
| admin | admin123 | ADMIN |

## 🔍 JWT Token Structure

The generated JWT tokens contain:
- **Subject**: Username
- **Issued At**: Token creation timestamp
- **Expiration**: Token expiry timestamp
- **Signature**: HMAC with SHA256 algorithm

## 🛡️ Security Features

- **Password Encryption**: BCrypt password hashing
- **Token Validation**: Automatic JWT token validation
- **Role-based Access Control**: Different access levels for USER and ADMIN roles
- **CORS Protection**: Configured for secure cross-origin requests
- **Session Management**: Stateless authentication using JWT

## 📝 Implementation Details

### JWT Flow
1. User sends login credentials
2. Server validates credentials and generates JWT token
3. Client stores JWT token
4. Client includes JWT token in Authorization header for subsequent requests
5. Server validates token and processes requests

### Security Configuration
- Custom JWT authentication filter
- Authentication entry point for unauthorized access
- User details service implementation
- Password encoding with BCrypt

## 🚨 Important Notes

- JWT tokens expire after 24 hours by default
- Store JWT tokens securely on the client side
- Use HTTPS in production environments
- Change the JWT secret key in production
- Regularly update dependencies for security patches

## 📞 Support

For any issues or questions regarding this JWT authentication implementation, please refer to the Spring Security and JWT documentation.
