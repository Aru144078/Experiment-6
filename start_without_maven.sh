#!/bin/bash

echo "🚀 Starting JWT Authentication Server without Maven"
echo "=================================================="

# Check if we can find Maven in different locations
MAVEN_FOUND=false

# Check common Maven locations
if [ -f "/opt/homebrew/bin/mvn" ]; then
    export PATH="/opt/homebrew/bin:$PATH"
    MAVEN_FOUND=true
    echo "✅ Found Maven at /opt/homebrew/bin/mvn"
elif [ -f "/usr/local/bin/mvn" ]; then
    export PATH="/usr/local/bin:$PATH"
    MAVEN_FOUND=true
    echo "✅ Found Maven at /usr/local/bin/mvn"
elif [ -f "$HOME/.homebrew/bin/mvn" ]; then
    export PATH="$HOME/.homebrew/bin:$PATH"
    MAVEN_FOUND=true
    echo "✅ Found Maven at $HOME/.homebrew/bin/mvn"
fi

if [ "$MAVEN_FOUND" = true ]; then
    echo "🔥 Starting server with Maven..."
    mvn spring-boot:run
else
    echo "❌ Maven not found. Please install Maven or use an IDE."
    echo ""
    echo "📋 Alternative ways to start the server:"
    echo ""
    echo "1️⃣ Install Maven:"
    echo "   brew install maven"
    echo "   mvn spring-boot:run"
    echo ""
    echo "2️⃣ Use IntelliJ IDEA:"
    echo "   - Open project as Maven project"
    echo "   - Run JwtAuthApplication.java"
    echo ""
    echo "3️⃣ Use Eclipse:"
    echo "   - Import as Maven project"
    echo "   - Run the main class"
    echo ""
    echo "4️⃣ Use VS Code with Java Extension Pack:"
    echo "   - Open folder"
    echo "   - Run the main class"
    echo ""
    echo "🔧 Once server is running, use these URLs in Postman:"
    echo "   - Login: POST http://localhost:8081/api/auth/login"
    echo "   - Protected: GET http://localhost:8081/api/protected/hello"
    echo "   - Public: GET http://localhost:8081/api/public/hello"
fi
