package com.datingapp.dto;

import java.sql.Timestamp;

public class ChatConversation {
    private int id;
    private String user1Username;
    private String user2Username;
    private String user1FullName;
    private String user2FullName;
    private String otherUsername;
    private String otherFullName;
    private String lastMessage;
    private Timestamp lastActivity;
    private Timestamp lastMessageTime;
    
    // Default constructor
    public ChatConversation() {}
    
    // Getters and Setters
    public int getId() {
        return id;
    }
    
    public void setId(int id) {
        this.id = id;
    }
    
    public String getUser1Username() {
        return user1Username;
    }
    
    public void setUser1Username(String user1Username) {
        this.user1Username = user1Username;
    }
    
    public String getUser2Username() {
        return user2Username;
    }
    
    public void setUser2Username(String user2Username) {
        this.user2Username = user2Username;
    }
    
    public String getUser1FullName() {
        return user1FullName;
    }
    
    public void setUser1FullName(String user1FullName) {
        this.user1FullName = user1FullName;
    }
    
    public String getUser2FullName() {
        return user2FullName;
    }
    
    public void setUser2FullName(String user2FullName) {
        this.user2FullName = user2FullName;
    }
    
    public String getOtherUsername() {
        return otherUsername;
    }
    
    public void setOtherUsername(String otherUsername) {
        this.otherUsername = otherUsername;
    }
    
    public String getOtherFullName() {
        return otherFullName;
    }
    
    public void setOtherFullName(String otherFullName) {
        this.otherFullName = otherFullName;
    }
    
    public String getLastMessage() {
        return lastMessage;
    }
    
    public void setLastMessage(String lastMessage) {
        this.lastMessage = lastMessage;
    }
    
    public Timestamp getLastActivity() {
        return lastActivity;
    }
    
    public void setLastActivity(Timestamp lastActivity) {
        this.lastActivity = lastActivity;
    }
    
    public Timestamp getLastMessageTime() {
        return lastMessageTime;
    }
    
    public void setLastMessageTime(Timestamp lastMessageTime) {
        this.lastMessageTime = lastMessageTime;
    }
}