# 🚀 QUICK START - JWT Authentication Server

## ❌ Current Status: Server NOT Running
The error `ECONNREFUSED 127.0.0.1:8081` means the server is not started.

## 🔥 IMMEDIATE SOLUTIONS

### Option 1: Wait for Maven Installation (Recommended)
Maven is currently installing in the background. Wait 2-3 minutes, then:
```bash
cd /Users/Personall/Desktop/Experiment-6
mvn spring-boot:run
```

### Option 2: Use IntelliJ IDEA (Fastest)
1. Open IntelliJ IDEA
2. File → Open → Select `/Users/Personall/Desktop/Experiment-6`
3. Wait for Maven import to complete
4. Right-click `JwtAuthApplication.java` → Run

### Option 3: Use VS Code
1. Open VS Code
2. Install Java Extension Pack if not installed
3. Open the project folder
4. Press F5 or go to Run and Debug → Run Java Application

### Option 4: Use Eclipse
1. Open Eclipse
2. File → Import → Maven → Existing Maven Projects
3. Select `/Users/Personall/Desktop/Experiment-6`
4. Run `JwtAuthApplication.java`

## 🌐 Once Server is Running - Postman URLs

### 🔐 LOGIN (Get JWT Token)
- **Method**: POST
- **URL**: `http://localhost:8081/api/auth/login`
- **Headers**: `Content-Type: application/json`
- **Body**: 
```json
{
  "username": "user123",
  "password": "password123"
}
```

### 🛡️ PROTECTED ENDPOINT
- **Method**: GET
- **URL**: `http://localhost:8081/api/protected/hello`
- **Headers**: `Authorization: Bearer <your_jwt_token>`

### 🌐 PUBLIC ENDPOINT
- **Method**: GET
- **URL**: `http://localhost:8081/api/public/hello`
- **No authentication required**

### 👤 USER PROFILE
- **Method**: GET
- **URL**: `http://localhost:8081/api/auth/profile`
- **Headers**: `Authorization: Bearer <your_jwt_token>`

### 🔧 ADMIN DASHBOARD
- **Method**: POST
- **URL**: `http://localhost:8081/api/auth/login`
- **Body**: 
```json
{
  "username": "admin",
  "password": "admin123"
}
```
Then:
- **Method**: GET
- **URL**: `http://localhost:8081/api/admin/dashboard`
- **Headers**: `Authorization: Bearer <admin_jwt_token>`

## 📊 Database Console
- **URL**: `http://localhost:8081/h2-console`
- **JDBC URL**: `jdbc:h2:mem:testdb`
- **Username**: `sa`
- **Password**: `password`

## 🔑 Test Users
| Username | Password | Role |
|----------|----------|------|
| user123 | password123 | USER |
| admin | admin123 | ADMIN |

## 📸 Assignment Screenshots Required

1. **Login Request**: POST to `/api/auth/login` with credentials
2. **Protected Route**: GET to `/api/protected/hello` with JWT token
3. **Token Validation**: Access attempt without/invalid token

## 🚨 Important Notes
- Server runs on **port 8081** (not 8080)
- Wait for Maven installation to complete if using command line
- IDE method is fastest and most reliable
- All endpoints are fully functional once server starts

## ⏱️ Current Status Check
To check if Maven installation is complete:
```bash
which mvn
```

To check if server is running:
```bash
curl http://localhost:8081/api/public/hello
```

**Start the server using one of the options above, then test with Postman!**
