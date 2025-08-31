<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page import="com.datingapp.dto.*" %>
<%@ page import="com.datingapp.dto.UserProfile" %>
<%@ page import="java.text.SimpleDateFormat" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Chat - Dating App</title>

<link rel="stylesheet" href="/DApp/styles/Home.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<style>
.chat-container {
    max-width: 800px;
    margin: 0 auto;
    height: 600px;
    background: white;
    border-radius: 16px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    display: flex;
    flex-direction: column;
    overflow: hidden;
}

.chat-header {
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    padding: 20px;
    color: white;
    display: flex;
    align-items: center;
    gap: 15px;
}

.back-btn {
    background: rgba(255, 255, 255, 0.2);
    border: none;
    color: white;
    width: 40px;
    height: 40px;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    transition: background 0.2s ease;
}

.back-btn:hover {
    background: rgba(255, 255, 255, 0.3);
}

.chat-user-avatar {
    width: 50px;
    height: 50px;
    background: rgba(255, 255, 255, 0.2);
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    font-size: 20px;
    font-weight: 600;
}

.chat-user-info h2 {
    margin: 0;
    font-size: 18px;
    font-weight: 600;
}

.chat-user-info p {
    margin: 2px 0 0 0;
    opacity: 0.9;
    font-size: 14px;
}

.chat-messages {
    flex: 1;
    padding: 20px;
    overflow-y: auto;
    background: #f8f9fa;
    display: flex;
    flex-direction: column;
    gap: 15px;
}

.message {
    max-width: 70%;
    padding: 12px 16px;
    border-radius: 18px;
    position: relative;
    word-wrap: break-word;
}

.message.sent {
    align-self: flex-end;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border-bottom-right-radius: 6px;
}

.message.received {
    align-self: flex-start;
    background: white;
    color: #333;
    border: 1px solid #e1e5e9;
    border-bottom-left-radius: 6px;
}

.message-text {
    font-size: 14px;
    line-height: 1.4;
    margin-bottom: 4px;
}

.message-time {
    font-size: 11px;
    opacity: 0.7;
    text-align: right;
}

.message.received .message-time {
    text-align: left;
}

.chat-input-container {
    padding: 20px;
    border-top: 1px solid #e1e5e9;
    background: white;
}

.chat-input-form {
    display: flex;
    gap: 10px;
    align-items: flex-end;
}

.message-input {
    flex: 1;
    padding: 12px 16px;
    border: 2px solid #e1e5e9;
    border-radius: 25px;
    font-size: 14px;
    resize: none;
    max-height: 100px;
    min-height: 44px;
    font-family: 'Inter', sans-serif;
}

.message-input:focus {
    outline: none;
    border-color: #667eea;
}

.send-btn {
    width: 44px;
    height: 44px;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    border: none;
    border-radius: 50%;
    color: white;
    font-size: 16px;
    cursor: pointer;
    display: flex;
    align-items: center;
    justify-content: center;
    transition: all 0.2s ease;
}

.send-btn:hover {
    background: linear-gradient(135deg, #5a67d8 0%, #6b46a6 100%);
    transform: scale(1.05);
}

.send-btn:disabled {
    opacity: 0.5;
    cursor: not-allowed;
    transform: none;
}

.empty-chat {
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    flex: 1;
    color: #666;
    text-align: center;
}

.empty-chat i {
    font-size: 64px;
    color: #ccc;
    margin-bottom: 20px;
}

.error-message {
    background: #f8d7da;
    color: #721c24;
    padding: 15px;
    border-radius: 8px;
    margin: 20px;
    text-align: center;
}

.success-message {
    background: #d4edda;
    color: #155724;
    padding: 15px;
    border-radius: 8px;
    margin: 20px;
    text-align: center;
}
</style>
</head>

<body>
<div class="floating-hearts" id="floatingHearts"></div>

<div class="nav-bar">
    <div class="nav-left">
        <form action="Profile" method="get">
            <button class="profile-btn" title="View Profile">
                <i class="fas fa-user-circle"></i>
                Profile
            </button>
        </form>
    </div>
    
    <div class="nav-buttons">
        <form action="Home" method="get">
            <button class="nav-btn" title="Home">
                <i class="fas fa-home"></i>
                Home
            </button>
        </form>
        
        <button class="nav-btn active" title="Messages">
            <i class="fas fa-messages"></i>
            Chat
        </button>
        
        <button class="nav-btn" onclick="location.href='about.jsp'" title="About Us">
            <i class="fas fa-info-circle"></i>
            About
        </button>
        
        <button class="nav-btn" onclick="location.href='filters.jsp'" title="Filter Preferences">
            <i class="fas fa-sliders-h"></i>
            Filters
        </button>
        <form action="Logout" method="post">
            <button class="nav-btn logout-btn" title="Sign Out">
                <i class="fas fa-sign-out-alt"></i>
                Logout
            </button>
        </form>
    </div>
</div>

<div class="main-content">
    <% 
    String errorMessage = (String) request.getAttribute("errorMessage");
    String successMessage = (String) request.getAttribute("successMessage");
    
    if (errorMessage != null) { 
    %>
        <div class="error-message">
            <i class="fas fa-exclamation-triangle"></i> <%= errorMessage %>
        </div>
    <% } %>
    
    <% if (successMessage != null) { %>
        <div class="success-message">
            <i class="fas fa-check-circle"></i> <%= successMessage %>
        </div>
    <% } %>

    <div class="chat-container">
        <% 
        UserProfile otherUser = (UserProfile) request.getAttribute("otherUser");
        String currentUser = (String) request.getAttribute("currentUser");
        String chatWithUser = (String) request.getAttribute("chatWithUser");
        
        if (otherUser != null) { 
        %>
        
        <div class="chat-header">
            <button class="back-btn" onclick="location.href='Chat'" title="Back to Chat List">
                <i class="fas fa-arrow-left"></i>
            </button>
            <div class="chat-user-avatar">
                <%= otherUser.getUsername().substring(0, 1).toUpperCase() %>
            </div>
            <div class="chat-user-info">
                <h2><%= otherUser.getFullName() %></h2>
                <p>@<%= otherUser.getUsername() %></p>
            </div>
        </div>
        
        <div class="chat-messages" id="chatMessages">
            <%
                List<ChatMessage> messages = (List<ChatMessage>) request.getAttribute("messages");
                SimpleDateFormat sdf = new SimpleDateFormat("MMM dd, HH:mm");
                
                if (messages != null && !messages.isEmpty()) {
                    for (ChatMessage message : messages) {
                        boolean isSent = message.getSenderUsername().equals(currentUser);
                        String messageClass = isSent ? "sent" : "received";
            %>
                <div class="message <%= messageClass %>">
                    <div class="message-text"><%= message.getMessageText() %></div>
                    <div class="message-time">
                        <%= sdf.format(message.getTimestamp()) %>
                        <% if (isSent) { %>
                            <i class="fas fa-check" style="margin-left: 5px;"></i>
                        <% } %>
                    </div>
                </div>
            <% 
                }
                } else { 
            %>
                <div class="empty-chat">
                    <i class="fas fa-comment-dots"></i>
                    <h3>Start your conversation</h3>
                    <p>Send a message to <%= otherUser.getFullName() %> to begin chatting!</p>
                </div>
            <% 
                }
            %>
        </div>
        
        <div class="chat-input-container">
            <form action="ChatWith" method="post" class="chat-input-form" id="chatForm">
                <input type="hidden" name="chatWith" value="<%= chatWithUser %>">
                <textarea 
                    name="messageText" 
                    class="message-input" 
                    placeholder="Type your message..." 
                    rows="1"
                    id="messageInput"
                    required></textarea>
                <button type="submit" class="send-btn" id="sendBtn" title="Send Message">
                    <i class="fas fa-paper-plane"></i>
                </button>
            </form>
        </div>
        
        <% } else { %>
        <div class="empty-chat">
            <i class="fas fa-user-slash"></i>
            <h3>User not found</h3>
            <p>The user you're trying to chat with doesn't exist.</p>
            <button onclick="location.href='Chat'" class="start-chatting-btn">
                Back to Conversations
            </button>
        </div>
        <% } %>
    </div>
</div>

<script>
// Auto-resize textarea
document.addEventListener('DOMContentLoaded', function() {
    const messageInput = document.getElementById('messageInput');
    const chatMessages = document.getElementById('chatMessages');
    
    if (messageInput) {
        messageInput.addEventListener('input', function() {
            this.style.height = 'auto';
            this.style.height = Math.min(this.scrollHeight, 100) + 'px';
        });
        
        // Handle Enter key (send message)
        messageInput.addEventListener('keydown', function(e) {
            if (e.key === 'Enter' && !e.shiftKey) {
                e.preventDefault();
                document.getElementById('chatForm').submit();
            }
        });
    }
    
    // Scroll to bottom of messages
    if (chatMessages) {
        chatMessages.scrollTop = chatMessages.scrollHeight;
    }
    
    // Auto-refresh messages every 3 seconds
    setInterval(function() {
        const chatWith = '<%= chatWithUser %>';
        if (chatWith && chatWith !== 'null') {
            // Only refresh if user hasn't typed anything
            if (!messageInput.value.trim()) {
                location.reload();
            }
        }
    }, 3000);
});

// Floating hearts animation
function createFloatingHeart() {
    const heartsContainer = document.getElementById('floatingHearts');
    if (!heartsContainer) return;
    
    const heart = document.createElement('div');
    heart.innerHTML = '💖';
    heart.style.cssText = `
        position: fixed;
        left: ${Math.random() * window.innerWidth}px;
        bottom: -20px;
        font-size: ${Math.random() * 10 + 15}px;
        animation: floatUp ${Math.random() * 3 + 6}s linear forwards;
        pointer-events: none;
        z-index: 1000;
        opacity: 0.7;
    `;
    
    heartsContainer.appendChild(heart);
    
    setTimeout(() => {
        if (heart.parentNode) {
            heart.remove();
        }
    }, 10000);
}

// Add CSS for floating hearts
const style = document.createElement('style');
style.textContent = `
    @keyframes floatUp {
        0% {
            transform: translateY(0) rotate(0deg);
            opacity: 0.7;
        }
        100% {
            transform: translateY(-100vh) rotate(360deg);
            opacity: 0;
        }
    }
`;
document.head.appendChild(style);

setInterval(createFloatingHeart, 5000);
</script>

</body>
</html>