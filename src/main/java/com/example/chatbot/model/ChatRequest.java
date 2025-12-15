package com.example.chatbot.model;

/**
 * Model class representing a chat request from the client.
 * Contains the user's message that will be sent to the Gemini API.
 */
public class ChatRequest {
    private String message;

    // Default constructor
    public ChatRequest() {
    }

    // Constructor with message
    public ChatRequest(String message) {
        this.message = message;
    }

    // Getter and Setter
    public String getMessage() {
        return message;
    }

    public void setMessage(String message) {
        this.message = message;
    }
}

