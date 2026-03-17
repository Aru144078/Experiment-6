# Screenshots for JWT Authentication Demo

This folder contains the required screenshots for demonstrating JWT authentication functionality.

## Required Screenshots

### 1. Login Request and JWT Token Response
**File**: `login_request_jwt_token.png`
- Show POST request to `http://localhost:8080/api/auth/login`
- Include request body with username: "user123" and password: "password123"
- Display successful response with JWT token

### 2. Access Protected Route with JWT Token
**File**: `protected_route_access.png`
- Show GET request to `http://localhost:8080/api/protected/hello`
- Include Authorization header: "Bearer <your_jwt_token>"
- Display successful response with user information

### 3. Token Validation/Invalidation
**File**: `token_validation.png`
- Show access attempt without JWT token or with invalid token
- Display 401 Unauthorized response
- Or show logout functionality if implemented

## How to Take Screenshots

1. **Open Postman**
2. **Login Request**:
   - Create a new POST request
   - URL: `http://localhost:8080/api/auth/login`
   - Body → raw → JSON: `{"username": "user123", "password": "password123"}`
   - Send request and capture screenshot

3. **Protected Route Access**:
   - Copy the JWT token from login response
   - Create a new GET request
   - URL: `http://localhost:8080/api/protected/hello`
   - Headers → Authorization: `Bearer <paste_jwt_token_here>`
   - Send request and capture screenshot

4. **Token Validation**:
   - Try accessing protected route without token
   - Or use an invalid/expired token
   - Capture the 401 error response

## Tips for Good Screenshots

- Include the entire Postman window
- Show the URL, method, headers, and body clearly
- Capture both request and response
- Ensure text is readable
- Use PNG format for better quality
