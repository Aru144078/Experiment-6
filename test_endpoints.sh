#!/bin/bash

echo "🚀 JWT Authentication Server Test Script"
echo "=========================================="
echo ""

BASE_URL="http://localhost:8081"

echo "📡 Testing server connectivity..."
echo ""

# Test 1: Public endpoint (should work without authentication)
echo "1️⃣ Testing PUBLIC endpoint:"
echo "curl -v $BASE_URL/api/public/hello"
echo ""
curl -v "$BASE_URL/api/public/hello" 2>/dev/null || echo "❌ Server not running on port 8081"
echo ""

# Test 2: Login endpoint
echo "2️⃣ Testing LOGIN endpoint:"
echo "curl -X POST $BASE_URL/api/auth/login \\"
echo "  -H 'Content-Type: application/json' \\"
echo "  -d '{\"username\":\"user123\",\"password\":\"password123\"}'"
echo ""
LOGIN_RESPONSE=$(curl -s -X POST "$BASE_URL/api/auth/login" \
  -H 'Content-Type: application/json' \
  -d '{"username":"user123","password":"password123"}' 2>/dev/null)

if [[ $LOGIN_RESPONSE == *"token"* ]]; then
    echo "✅ Login successful!"
    echo "Response: $LOGIN_RESPONSE"
    
    # Extract token
    TOKEN=$(echo $LOGIN_RESPONSE | grep -o '"token":"[^"]*"' | cut -d'"' -f4)
    echo ""
    echo "🔑 Extracted Token: $TOKEN"
    echo ""
    
    # Test 3: Protected endpoint with token
    echo "3️⃣ Testing PROTECTED endpoint with JWT token:"
    echo "curl -X GET $BASE_URL/api/protected/hello \\"
    echo "  -H 'Authorization: Bearer $TOKEN'"
    echo ""
    PROTECTED_RESPONSE=$(curl -s -X GET "$BASE_URL/api/protected/hello" \
      -H "Authorization: Bearer $TOKEN" 2>/dev/null)
    
    if [[ $PROTECTED_RESPONSE == *"Hello from protected endpoint"* ]]; then
        echo "✅ Protected endpoint accessible!"
        echo "Response: $PROTECTED_RESPONSE"
    else
        echo "❌ Protected endpoint failed"
        echo "Response: $PROTECTED_RESPONSE"
    fi
    echo ""
    
    # Test 4: User profile
    echo "4️⃣ Testing USER PROFILE endpoint:"
    echo "curl -X GET $BASE_URL/api/auth/profile \\"
    echo "  -H 'Authorization: Bearer $TOKEN'"
    echo ""
    PROFILE_RESPONSE=$(curl -s -X GET "$BASE_URL/api/auth/profile" \
      -H "Authorization: Bearer $TOKEN" 2>/dev/null)
    echo "Response: $PROFILE_RESPONSE"
    echo ""
    
    # Test 5: Admin login
    echo "5️⃣ Testing ADMIN login:"
    echo "curl -X POST $BASE_URL/api/auth/login \\"
    echo "  -H 'Content-Type: application/json' \\"
    echo "  -d '{\"username\":\"admin\",\"password\":\"admin123\"}'"
    echo ""
    ADMIN_RESPONSE=$(curl -s -X POST "$BASE_URL/api/auth/login" \
      -H 'Content-Type: application/json' \
      -d '{"username":"admin","password":"admin123"}' 2>/dev/null)
    
    if [[ $ADMIN_RESPONSE == *"token"* ]]; then
        echo "✅ Admin login successful!"
        ADMIN_TOKEN=$(echo $ADMIN_RESPONSE | grep -o '"token":"[^"]*"' | cut -d'"' -f4)
        
        # Test 6: Admin dashboard
        echo "6️⃣ Testing ADMIN DASHBOARD:"
        echo "curl -X GET $BASE_URL/api/admin/dashboard \\"
        echo "  -H 'Authorization: Bearer $ADMIN_TOKEN'"
        echo ""
        ADMIN_DASHBOARD=$(curl -s -X GET "$BASE_URL/api/admin/dashboard" \
          -H "Authorization: Bearer $ADMIN_TOKEN" 2>/dev/null)
        echo "Response: $ADMIN_DASHBOARD"
    else
        echo "❌ Admin login failed"
    fi
    
else
    echo "❌ Login failed or server not running"
    echo "Response: $LOGIN_RESPONSE"
fi

echo ""
echo "🔧 H2 Console: $BASE_URL/h2-console"
echo "📊 JDBC URL: jdbc:h2:mem:testdb"
echo "👤 Username: sa"
echo "🔑 Password: password"
