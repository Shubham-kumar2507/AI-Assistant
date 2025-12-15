# Web-Based Chatbot Using Spring Boot and Gemini API

A simple web-based chatbot application that demonstrates backend request-response flow, REST-based communication, and integration with external APIs using Java Spring Boot and Google's Gemini API.

## Project Overview

This project implements a minimal web-based chatbot system where:
- Users enter messages through a web interface
- The backend receives the input and forwards it to the Gemini API
- The API response is sent back and displayed to the user

## Features

- ✅ Basic web interface for user interaction
- ✅ Spring Boot backend processing
- ✅ Integration with Gemini API for chatbot responses
- ✅ Standard Maven-based project structure
- ✅ REST-based communication between frontend and backend
- ✅ Layered architecture (Controller, Service, Model)
- ✅ Hardcoded responses for testing (no API key required for demo)
- ✅ Simple one-command execution scripts

## Prerequisites

- Java 17 or higher
- Maven 3.6 or higher
- Gemini API key (Get one from [Google AI Studio](https://makersuite.google.com/app/apikey))

## Project Structure

```
chatbot/
├── src/
│   └── main/
│       ├── java/
│       │   └── com/example/chatbot/
│       │       ├── ChatbotApplication.java
│       │       ├── controller/
│       │       │   └── ChatController.java
│       │       ├── service/
│       │       │   └── ChatService.java
│       │       └── model/
│       │           ├── ChatRequest.java
│       │           └── ChatResponse.java
│       └── resources/
│           ├── templates/
│           │   └── index.html
│           ├── static/
│           │   └── style.css
│           └── application.properties
├── pom.xml
├── README.md
└── .gitignore
```

## Quick Start (One-Command Execution)

### Option 1: Using PowerShell (Recommended for Windows)
```powershell
.\run.ps1
```

### Option 2: Using Command Prompt (CMD)
```cmd
run.bat
```

### What These Scripts Do
1. 🔨 Clean and build the project using Maven
2. 📦 Create an executable JAR file
3. 🚀 Start the application on `http://localhost:8080`
4. 📝 Display available test commands

**The scripts are located in the project root directory.**

---

## Setup Instructions

1. **Clone or download the project**
   ```bash
   git clone <repository-url>
   cd chatbot
   ```

2. **For Production - Configure the Gemini API Key**
   - Open `src/main/resources/application.properties`
   - Replace `YOUR_API_KEY` with your actual Gemini API key:
     ```properties
     gemini.api.key=your-actual-api-key-here
     ```

3. **Run with One Command**
   - **PowerShell**: `.\run.ps1`
   - **CMD**: `run.bat`
   - Or manually run: `mvn clean compile package -DskipTests && java -jar target/chatbot-1.0.0.jar`

4. **Access the application**
   - Open your web browser
   - Navigate to `http://localhost:8080`
   - Start chatting!

## Testing the Application

### Hardcoded Test Responses (No API Key Required)

The application includes hardcoded responses for testing common queries. You can test without configuring a Gemini API key!

**Try these test queries:**

| Query | Response |
|-------|----------|
| `hello` or `hi` | Greeting message |
| `how are you?` | How are you response |
| `what is devops?` | Detailed DevOps explanation |
| `what is maven?` | Maven build tool explanation |
| `what is spring boot?` | Spring Boot framework explanation |
| `what is this?` or `tell me about this app` | Application description |
| `help` | List of available commands |
| `thank you` | Gratitude response |
| `yes` or `no` | Simple yes/no responses |

**Example Test Flow:**
1. Open `http://localhost:8080`
2. Type `hello` in the chat input
3. Press Enter or click Send
4. You'll receive: *"Hello! 👋 Welcome to the Web-Based Chatbot. How can I help you today?"*

### Production Mode (With Real Gemini API)

For production use with real AI responses:
1. Set your Gemini API key in `application.properties`
2. The service will use the hardcoded responses first, then fall back to the Gemini API for unknown queries

---

## Architecture

The system follows a client-server architecture with a layered design:

```
User (Web Browser)
        |
        | HTTP Request (User Message)
        v
Spring Boot Backend
        |
        v
Controller Layer (ChatController)
        |
        v
Service Layer (ChatService)
        |
        | API Request
        v
Gemini API
        |
        | API Response
        v
Spring Boot Backend
        |
        | HTTP Response
        v
User (Web Browser)
```

### Layer Responsibilities

- **Controller Layer**: Handles HTTP requests from the frontend and sends responses back
- **Service Layer**: Contains core application logic and manages communication with the Gemini API
- **Model Layer**: Defines request and response data objects

## API Endpoints

### GET `/`
Serves the main web page (index.html)

### POST `/api/chat`
Sends a chat message to the backend and receives a response.

**Request Body:**
```json
{
  "message": "Hello, how are you?"
}
```

**Response:**
```json
{
  "response": "I'm doing well, thank you for asking!"
}
```

## Technologies Used

- **Java 17**: Primary programming language
- **Spring Boot 3.2.0**: Backend web framework
- **Maven**: Build and dependency management
- **Thymeleaf**: Template engine for HTML
- **WebClient**: HTTP client for API calls
- **HTML & CSS**: Frontend interface
- **Gemini API**: External chatbot service

## Development

### Building the Project
```bash
mvn clean package
```

### Running Tests
```bash
mvn test
```

### Running in Development Mode
The application includes Spring Boot DevTools for automatic restarts during development.

## Configuration

All configuration is done through `src/main/resources/application.properties`:

- `server.port`: Server port (default: 8080)
- `gemini.api.key`: Your Gemini API key (required)
- `gemini.api.url`: Gemini API endpoint URL

## Limitations

This project intentionally excludes:
- Database integration
- User authentication and authorization
- Chat history storage
- Advanced frontend frameworks
- AI model training or modification

The scope is limited to ensure simplicity and clear understanding of core backend concepts.

## Troubleshooting

### API Key Issues
- Ensure your API key is correctly set in `application.properties`
- Verify the API key is valid and has proper permissions
- Check that you're using the correct API endpoint URL

### Connection Issues
- Verify your internet connection
- Check if the Gemini API is accessible
- Review the application logs for detailed error messages

## License

This project is created for educational purposes.

## Author

Created as part of a learning project to understand Spring Boot backend development and API integration.

