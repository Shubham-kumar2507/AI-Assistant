# 🧪 Hardcoded Responses Reference

This document lists all the hardcoded test responses available in the chatbot application.

## Query Categories and Responses

### 1. 👋 Greeting Responses

**Trigger Keywords:**
- `hello`
- `hi`
- `hii`
- `hey`
- `greetings`

**Response:**
```
Hello! 👋 Welcome to the Web-Based Chatbot. How can I help you today?
```

---

### 2. 😊 Status Inquiry Responses

**Trigger Keywords:**
- `how are you`
- `how are you?`
- `how are you doing`

**Response:**
```
I'm doing great, thank you for asking! 😊 I'm here to help you with any questions about DevOps, Maven, or anything else. What would you like to know?
```

---

### 3. 🔧 DevOps Information

**Trigger Keywords:**
- `what is devops`
- `what is devops?`
- `devops` (with "what" or "explain")

**Response:**
```
DevOps is a set of practices, tools, and a culture that combines software development (Dev) and IT operations (Ops). Key aspects of DevOps include:

• Automation of deployment and infrastructure management
• Continuous Integration/Continuous Deployment (CI/CD)
• Infrastructure as Code (IaC)
• Monitoring and logging
• Collaboration between development and operations teams

DevOps aims to shorten the development lifecycle and deliver updates more frequently with better quality.
```

---

### 4. 🏗️ Maven Information

**Trigger Keywords:**
- `what is maven`
- `what is maven?`
- `maven` (with "what" or "explain")

**Response:**
```
Maven is a build automation and project management tool primarily used in Java development. Key features include:

• Dependency Management - Automatically downloads and manages project dependencies
• Build Automation - Standardized build process through build lifecycle phases
• Project Structure - Enforces a standard directory structure
• Plugin System - Extensible through plugins for various tasks
• POM (Project Object Model) - XML file that describes the project

Maven simplifies Java project management and is widely used in enterprise development.
```

---

### 5. 🍃 Spring Boot Information

**Trigger Keywords:**
- `what is spring boot`
- `what is spring boot?`
- `spring boot` (with "what" or "explain")

**Response:**
```
Spring Boot is a framework that simplifies the development of standalone, production-ready Spring applications. Key features:

• Auto-configuration - Automatically configures Spring application based on classpath
• Embedded servers - Includes embedded Tomcat, Jetty, or Undertow
• Standalone JAR - Package application as an executable JAR file
• Starter Dependencies - Simplified dependency management
• Actuator - Built-in monitoring and metrics

Spring Boot is ideal for building microservices and RESTful APIs quickly.
```

---

### 6. ℹ️ Application Information

**Trigger Keywords:**
- `what is this`
- `what is this?`
- `tell me about this app`
- `what does this chatbot do`

**Response:**
```
This is a Web-Based Chatbot built with Java Spring Boot and integrated with the Gemini API. The application demonstrates:

• Spring Boot backend architecture
• REST API communication
• Integration with third-party APIs
• Layered architecture (Controller → Service → Model)
• Maven project structure

You can ask me anything, and I'll try to help! For testing, I have hardcoded responses for common questions like 'What is DevOps?', 'What is Maven?', etc.
```

---

### 7. ❓ Help/Command List

**Trigger Keywords:**
- `help`
- `help me`
- `?`
- `what can you do`

**Response:**
```
I can help you with questions about:

• DevOps and best practices
• Maven and Java build tools
• Spring Boot framework
• REST APIs and backend development
• Web application architecture

Try asking me: 'What is DevOps?', 'What is Maven?', 'How are you?', or any other question!
```

---

### 8. 🙏 Gratitude Responses

**Trigger Keywords:**
- `thank`
- `thanks`
- `thank you`
- `thank you?`

**Response:**
```
You're welcome! 😊 Feel free to ask me more questions anytime. I'm here to help!
```

---

### 9. ✅ Affirmative Responses

**Trigger Keywords:**
- `yes`
- `yeah`
- `ok`
- `okay`

**Response:**
```
Great! 👍 Is there anything else you'd like to know?
```

---

### 10. ❌ Negative Responses

**Trigger Keywords:**
- `no`
- `nope`

**Response:**
```
Alright! Feel free to ask me anything if you need help. I'm always here!
```

---

## How Hardcoded Responses Work

### Response Priority
1. **First**: Check for hardcoded test responses (fastest)
2. **Second**: If no match, call Gemini API (if API key is configured)
3. **Third**: Return error message if API fails

### Case Insensitivity
All queries are converted to lowercase before matching, so:
- `HELLO` = `hello` = `Hello` ✅
- `WHAT IS DEVOPS?` = `what is devops?` ✅

### Partial Matching
Some queries use partial matching:
- "**devops** and **what**" together trigger DevOps response
- "**maven** and **explain**" trigger Maven response

### Trimming Whitespace
Leading/trailing spaces are automatically removed:
- `"  hello  "` = `"hello"` ✅
- `"  what is devops?  "` = `"what is devops?"` ✅

---

## Testing Workflow

### Step 1: Start Application
```powershell
.\run.ps1
```
or
```cmd
run.bat
```

### Step 2: Open Browser
Navigate to `http://localhost:8080`

### Step 3: Test Queries
Try each query from the categories above:
- Type query in text input
- Press Enter or click Send
- See the hardcoded response immediately

### Step 4: Verify Without API
Notice that responses appear instantly without any API key configured!

---

## Adding More Hardcoded Responses

To add more test responses, edit `src/main/java/com/example/chatbot/service/ChatService.java`:

### Locate the `getHardcodedResponse()` method:

```java
private String getHardcodedResponse(String message) {
    String lowerMessage = message.toLowerCase().trim();
    
    // Add your new response here:
    if (lowerMessage.contains("new query")) {
        return "Your response here";
    }
    
    // ... existing responses ...
    
    return null; // No match
}
```

### Add new response example:

```java
// Java Interview Questions
if (lowerMessage.contains("java") && lowerMessage.contains("interview")) {
    return "Here are common Java interview questions...\n\n• What is OOP?\n• What is inheritance?\n...";
}
```

### Then rebuild:
```bash
mvn clean package -DskipTests
```

---

## Performance Notes

- **Hardcoded responses**: ~1-5ms response time (instant)
- **Gemini API**: ~500ms-2000ms response time (variable)
- **No network dependency**: Test offline with hardcoded responses

---

## Summary

✅ **20+ hardcoded test responses**
✅ **Case-insensitive matching**
✅ **Whitespace trimming**
✅ **Instant responses (no API required)**
✅ **Easy to extend with more responses**
✅ **Fallback to Gemini API available**

Start testing now with `.\run.ps1` or `run.bat`! 🚀
