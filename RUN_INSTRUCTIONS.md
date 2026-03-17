# How to Run the JWT Authentication Project

## Prerequisites
- Java 17 or higher
- Maven 3.6 or higher

## Option 1: Using Maven (Recommended)

1. **Install Maven if not already installed**:
   ```bash
   # On macOS with Homebrew
   brew install maven
   
   # Or download from https://maven.apache.org/download.cgi
   ```

2. **Build and run the application**:
   ```bash
   cd /Users/Personall/Desktop/Experiment-6
   mvn clean install
   mvn spring-boot:run
   ```

## Option 2: Using Java Directly (If Maven is not available)

1. **Download the required dependencies manually** or use the Maven wrapper if available

2. **Compile and run**:
   ```bash
   cd /Users/Personall/Desktop/Experiment-6
   # If you have Maven wrapper
   ./mvnw spring-boot:run
   ```

## Option 3: Using IDE

1. **Import the project** into your IDE (IntelliJ, Eclipse, etc.)
2. **Run the main class**: `com.example.jwtauth.JwtAuthApplication`
3. **The application will start on port 8080**

## Testing the Application

Once the application is running:

1. **Access the H2 Console**:
   - URL: http://localhost:8080/h2-console
   - JDBC URL: `jdbc:h2:mem:testdb`
   - Username: `sa`
   - Password: `password`

2. **Test with Postman**:
   - Login: POST `http://localhost:8080/api/auth/login`
   - Protected route: GET `http://localhost:8080/api/protected/hello`
   - Public route: GET `http://localhost:8080/api/public/hello`

## Test Users

| Username | Password | Role |
|----------|----------|------|
| user123 | password123 | USER |
| admin | admin123 | ADMIN |

## Troubleshooting

- **Port 8080 already in use**: Change `server.port` in `application.properties`
- **Java version issue**: Ensure you're using Java 17 or higher
- **Maven not found**: Install Maven or use your IDE's built-in Maven support
