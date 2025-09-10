# Deploy Assistant

A unified deployment management system with web UI for managing and monitoring deployment tasks.

## Features

- **Task Management**: Create and manage deployment tasks with custom parameters
- **Sequential Execution**: Tasks are executed sequentially to prevent conflicts
- **Custom Timeouts**: Set custom timeout values for individual tasks
- **Real-time Monitoring**: Monitor task status and execution logs in real-time
- **Web Interface**: React-based UI for easy task submission and monitoring
- **Retry Logic**: Configurable retry strategies for failed tasks

## Architecture

This is a unified Spring Boot application that serves both the REST API backend and the React frontend:

- **Backend**: Spring Boot with JPA, H2 database, and REST API
- **Frontend**: React with TypeScript, Ant Design UI components
- **Build**: Single Maven build that compiles both backend and frontend

## Quick Start

### Prerequisites

- Java 17 or higher
- Maven 3.6 or higher
- Node.js 18 or higher (downloaded automatically during build)

### Build and Run

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd deploy-assistant
   ```

2. **Build the application**
   ```bash
   mvn clean package
   ```
   This will:
   - Install Node.js and npm automatically
   - Install frontend dependencies
   - Build the React frontend
   - Compile the Java backend
   - Package everything into a single JAR file

3. **Run the application**
   ```bash
   java -jar target/deploy-assistant-1.0.0.jar
   ```
   
   The application will start on port 8081 by default.

4. **Access the application**
   - Web Interface: http://localhost:8081
   - H2 Console: http://localhost:8081/h2-console
   - Health Check: http://localhost:8081/actuator/health

## Development

### Backend Development

The backend is a standard Spring Boot application located in `src/main/java`.

### Frontend Development

The frontend source code is in the `frontend/` directory. For frontend development:

```bash
cd frontend
npm install
npm run dev
```

This will start the Vite development server on port 5173 with hot reload.

### Database

The application uses H2 in-memory database by default. The database is initialized with sample task definitions on startup.

## Configuration

Main configuration is in `src/main/resources/application.properties`:

- `server.port`: Server port (default: 8081)
- Database settings
- Logging configuration

## API Endpoints

- `GET /api/tasks/definitions` - Get all task definitions
- `POST /api/tasks/submit` - Submit a new task
- `GET /api/tasks/active` - Get active tasks
- `GET /api/tasks/all` - Get all tasks
- `POST /api/tasks/{id}/cancel` - Cancel a task

## Deployment

The application is packaged as a standalone JAR file that includes:
- Spring Boot backend
- Static React frontend assets
- All dependencies

Simply deploy the JAR file to your target environment and run it with Java.

## Task Configuration

Tasks are defined in the database with:
- Command templates with parameter substitution
- Default timeout and retry settings
- Failure strategies (cancel or retry)

Example task definitions are created automatically on first startup.