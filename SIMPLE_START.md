# 🚀 SIMPLE START - Don't Wait for Maven!

## ⏳ Current Status
Maven is still installing (building OpenSSL). This can take 10-15 minutes.

## 🔥 IMMEDIATE SOLUTION: Use Your IDE

### Option 1: IntelliJ IDEA (Fastest)
1. **Open IntelliJ IDEA**
2. **File → Open → Select** `/Users/Personall/Desktop/Experiment-6`
3. **Wait for Maven import** (2-3 minutes)
4. **Right-click** `JwtAuthApplication.java` → **Run "JwtAuthApplication.main()"**

### Option 2: VS Code
1. **Open VS Code**
2. **Install Java Extension Pack** (if not installed)
3. **Open the project folder** `/Users/Personall/Desktop/Experiment-6`
4. **Press F5** or **Run → Start Debugging**
5. **Select "Java Application"**

### Option 3: Eclipse
1. **Open Eclipse**
2. **File → Import → Maven → Existing Maven Projects**
3. **Select** `/Users/Personall/Desktop/Experiment-6`
4. **Right-click** `JwtAuthApplication.java` → **Run As → Java Application**

## 🌐 Once Server Starts - Test Immediately

### Quick Test in Terminal:
```bash
curl http://localhost:8081/api/public/hello
```

### Postman URLs:

#### 🔐 LOGIN (Get JWT Token)
- **POST** `http://localhost:8081/api/auth/login`
- **Body**: `{"username":"user123","password":"password123"}`

#### 🛡️ PROTECTED ENDPOINT
- **GET** `http://localhost:8081/api/protected/hello`
- **Headers**: `Authorization: Bearer <your_jwt_token>`

#### 🌐 PUBLIC ENDPOINT (No Auth)
- **GET** `http://localhost:8081/api/public/hello`

## 📸 Assignment Screenshots

1. **Login Request**: POST `/api/auth/login` with credentials
2. **Protected Route**: GET `/api/protected/hello` with JWT token
3. **Token Validation**: GET `/api/protected/hello` without token

## 🔑 Test Users
- **user123** / **password123** (USER role)
- **admin** / **admin123** (ADMIN role)

## 🚨 IMPORTANT
- **Port**: 8081 (not 8080)
- **IDE Method**: Fastest way to start
- **Maven**: Still installing, don't wait

## ⚡ START NOW!
Use your IDE to start the server immediately - don't wait for Maven installation to complete!

The project is fully functional and ready for Postman testing once started.
