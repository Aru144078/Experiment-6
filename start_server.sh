#!/bin/bash

# Simple script to start the Spring Boot application
echo "Starting JWT Authentication Server..."

# Check if we can find Maven
if command -v mvn &> /dev/null; then
    echo "Using Maven to start the application..."
    mvn spring-boot:run
elif [ -f "./mvnw" ]; then
    echo "Using Maven wrapper to start the application..."
    ./mvnw spring-boot:run
else
    echo "Maven not found. Please install Maven or use an IDE to run the application."
    echo "You can also run the main class directly: com.example.jwtauth.JwtAuthApplication"
    exit 1
fi
