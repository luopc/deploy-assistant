@echo off
echo Starting Deploy Assistant...
echo.
echo Building the application...
call mvn clean package -DskipTests
if %ERRORLEVEL% neq 0 (
    echo Build failed!
    pause
    exit /b 1
)

echo.
echo Starting the application...
echo Access the web interface at: http://localhost:8081
echo.
java -jar target\deploy-assistant-1.0.0.jar
pause