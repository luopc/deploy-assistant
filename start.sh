#!/bin/bash

echo "Starting Deploy Assistant..."
echo

echo "Building the application..."
mvn clean package -DskipTests
if [ $? -ne 0 ]; then
    echo "Build failed!"
    exit 1
fi

echo
echo "Starting the application..."
echo "Access the web interface at: http://localhost:8081"
echo

java -jar target/deploy-assistant-1.0.0.jar