# 🚀 Quick Start Guide - Web-Based Chatbot

## One-Command Execution

### Option 1: PowerShell (Windows 10/11 - Recommended)
```powershell
.\run.ps1
```

### Option 2: Command Prompt (CMD)
```cmd
run.bat
```

### Option 3: Manual Maven Command
```bash
mvn clean compile package -DskipTests && java -jar target/chatbot-1.0.0.jar
```

---

## 🧪 Test the Chatbot (No API Key Required)

Once the application starts, open **http://localhost:8080** and try these test queries:

### Greeting Queries
- `hello` → Friendly greeting
- `hi` or `hii` → Welcome message
- `hey` → Greeting response

### Information Queries
- `what is devops?` → Detailed DevOps explanation
- `what is maven?` → Maven build tool overview
- `what is spring boot?` → Spring Boot framework info
- `what is this?` → Application description

### Interactive Queries
- `how are you?` → Status check
- `help` → List of available commands
- `thank you` → Gratitude acknowledgment
- `yes` / `no` → Simple responses

---

## 📁 Project Structure

```
devops/
├── run.ps1                 ← PowerShell script (one-command execution)
├── run.bat                 ← Batch script (one-command execution)
├── pom.xml                 ← Maven configuration
├── README.md               ← Full project documentation
├── src/
│   └── main/
│       ├── java/com/example/chatbot/
│       │   ├── ChatbotApplication.java
│       │   ├── controller/ChatController.java
│       │   ├── service/ChatService.java (with hardcoded responses)
│       │   └── model/ChatRequest.java & ChatResponse.java
│       └── resources/
│           ├── templates/index.html
│           ├── static/style.css
│           └── application.properties
└── target/
    └── chatbot-1.0.0.jar  ← Executable JAR file
```

---

## ⚙️ Configuration

### Default Settings
- **URL**: http://localhost:8080
- **Port**: 8080
- **API Key**: Not required for testing (hardcoded responses available)

### For Production (Real Gemini API)
Edit `src/main/resources/application.properties`:
```properties
gemini.api.key=your-actual-api-key-here
gemini.api.url=https://generativelanguage.googleapis.com/v1beta/models/gemini-pro:generateContent
```

---

## 🎯 Hardcoded Responses Implementation

The chatbot includes **20+ hardcoded responses** for testing without a Gemini API key:

| Category | Examples |
|----------|----------|
| **Greetings** | hello, hi, hii, hey |
| **Status** | how are you?, how are you doing? |
| **Technical Info** | what is devops?, what is maven?, what is spring boot? |
| **App Info** | what is this?, tell me about this app |
| **Help** | help, help me, ? |
| **Polite** | thank you, thanks, thank you? |
| **Simple** | yes, yeah, ok, no, nope |

---

## 📊 Architecture Overview

```
┌─────────────────┐
│   User Browser  │
│   (Frontend)    │
└────────┬────────┘
         │ HTTP POST /api/chat
         ↓
┌─────────────────┐
│  Spring Boot    │
│  Backend        │
└────────┬────────┘
         │
    ┌────┴────┐
    ↓         ↓
┌────────┐  ┌──────────────┐
│Hardcoded│ │ Gemini API   │
│Response? │ │ (if no match)│
└────────┘  └──────────────┘
    │         │
    └────┬────┘
         │ HTTP Response
         ↓
┌─────────────────┐
│   User Browser  │
│  (Display Chat) │
└─────────────────┘
```

---

## 🛠️ Troubleshooting

### Issue: Port 8080 is already in use
```powershell
# Option 1: Use a different port by modifying application.properties
# server.port=8081

# Option 2: Kill the process using port 8080
netstat -ano | findstr :8080
taskkill /PID <PID> /F
```

### Issue: Maven command not found
Ensure Maven is installed and added to your system PATH:
```powershell
mvn --version
```

### Issue: Java command not found
Ensure Java 17+ is installed:
```powershell
java -version
```

---

## 📝 Layers Explanation

### Controller Layer (ChatController.java)
- Handles HTTP GET/POST requests
- Routes `/` to homepage
- Routes `/api/chat` to chatbot endpoint

### Service Layer (ChatService.java)
- Contains core business logic
- Manages hardcoded responses
- Communicates with Gemini API (if needed)
- Parses API responses

### Model Layer
- **ChatRequest.java**: User message input
- **ChatResponse.java**: Chatbot response output

---

## 🔧 Development Commands

```bash
# Clean build
mvn clean

# Compile only
mvn compile

# Run tests
mvn test

# Package without tests
mvn package -DskipTests

# Full build and run
mvn clean compile package -DskipTests && java -jar target/chatbot-1.0.0.jar

# Using Spring Boot Maven plugin
mvn spring-boot:run
```

---

## 📚 Learning Outcomes

After using this project, you'll understand:
- ✅ Spring Boot application structure
- ✅ Maven build automation
- ✅ REST API endpoint design
- ✅ Layered architecture (MVC pattern)
- ✅ HTTP request/response flow
- ✅ Backend logic implementation
- ✅ External API integration

---

## 🎓 Project Scope

**Included:**
- Web interface for chatbot interaction
- Spring Boot backend
- REST-based communication
- Hardcoded test responses
- Gemini API integration support
- Maven project structure

**Not Included:**
- Database integration
- User authentication
- Chat history storage
- Advanced UI frameworks
- AI model training

---

## 📞 Support

For detailed documentation, see [README.md](README.md)

Enjoy testing the chatbot! 🚀
