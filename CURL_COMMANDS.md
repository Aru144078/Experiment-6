# 🚀 JWT Authentication - Curl Commands & Server Status

## 📡 Server Status Check

### Check if server is running:
```bash
curl -v http://localhost:8081/api/public/hello
```

**Expected Response if server is running:**
```json
{
  "message": "Hello from public endpoint!",
  "status": "accessible without authentication"
}
```

## 🔐 Authentication & Testing Commands

### 1. **Login (Get JWT Token)**
```bash
curl -X POST http://localhost:8081/api/auth/login \
  -H 'Content-Type: application/json' \
  -d '{"username":"user123","password":"password123"}'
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

### 2. **Access Protected Endpoint**
```bash
# Replace YOUR_JWT_TOKEN with the actual token from login
curl -X GET http://localhost:8081/api/protected/hello \
  -H 'Authorization: Bearer YOUR_JWT_TOKEN'
```

**Expected Response:**
```json
{
  "message": "Hello from protected endpoint!",
  "status": "accessible with valid JWT token",
  "user": "user123",
  "authorities": [{"authority": "ROLE_USER"}]
}
```

### 3. **Get User Profile**
```bash
curl -X GET http://localhost:8081/api/auth/profile \
  -H 'Authorization: Bearer YOUR_JWT_TOKEN'
```

### 4. **Admin Login**
```bash
curl -X POST http://localhost:8081/api/auth/login \
  -H 'Content-Type: application/json' \
  -d '{"username":"admin","password":"admin123"}'
```

### 5. **Access Admin Dashboard**
```bash
# Replace ADMIN_JWT_TOKEN with admin token
curl -X GET http://localhost:8081/api/admin/dashboard \
  -H 'Authorization: Bearer ADMIN_JWT_TOKEN'
```

### 6. **Public Endpoint (No Auth Required)**
```bash
curl -X GET http://localhost:8081/api/public/hello
```

### 7. **Test Invalid Token**
```bash
curl -X GET http://localhost:8081/api/protected/hello \
  -H 'Authorization: Bearer invalid_token_here'
```

**Expected Response:**
```json
{
  "status": 401,
  "error": "Unauthorized",
  "message": "Full authentication is required to access this resource"
}
```

### 8. **Test Without Token**
```bash
curl -X GET http://localhost:8081/api/protected/hello
```

## 🚀 How to Start the Server

### Option 1: Install Maven (Recommended)
```bash
brew install maven
cd /Users/Personall/Desktop/Experiment-6
mvn spring-boot:run
```

### Option 2: Use IntelliJ IDEA
1. Open the project as a Maven project
2. Run `JwtAuthApplication.java`

### Option 3: Use Eclipse
1. Import as Maven project
2. Run the main class

## 📊 Database Access

### H2 Console:
```bash
curl http://localhost:8081/h2-console
```

**Manual Access:**
- URL: http://localhost:8081/h2-console
- JDBC URL: `jdbc:h2:mem:testdb`
- Username: `sa`
- Password: `password`

## 🔧 Troubleshooting

### Check Port Availability:
```bash
lsof -i :8081
```

### Kill Process on Port 8081:
```bash
kill -9 $(lsof -t -i:8081)
```

### Check Java Version:
```bash
java -version
```

## 📸 Testing for Assignment

### Required Screenshots:
1. **Login Request**: Use command #2 above
2. **Protected Route**: Use command #3 above  
3. **Token Validation**: Use commands #7 or #8 above

### Quick Test Sequence:
```bash
# 1. Start server (in one terminal)
mvn spring-boot:run

# 2. Test login (in another terminal)
curl -X POST http://localhost:8081/api/auth/login \
  -H 'Content-Type: application/json' \
  -d '{"username":"user123","password":"password123"}'

# 3. Copy token and test protected route
curl -X GET http://localhost:8081/api/protected/hello \
  -H 'Authorization: Bearer PASTE_TOKEN_HERE'
```

## 🎯 Test Users

| Username | Password | Role |
|----------|----------|------|
| user123 | password123 | USER |
| admin | admin123 | ADMIN |

## 📝 Server Configuration

- **Port**: 8081 (changed from 8080 due to conflict)
- **Context**: Root (/)
- **Database**: H2 in-memory
- **JWT Expiration**: 24 hours
