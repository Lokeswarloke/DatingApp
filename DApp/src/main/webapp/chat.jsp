<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page import="com.datingapp.dto.*" %>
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
    padding: 20px;
}

.conversations-list {
    background: white;
    border-radius: 16px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    overflow: hidden;
}

.conversation-item {
    display: flex;
    align-items: center;
    padding: 20px;
    border-bottom: 1px solid #e1e5e9;
    cursor: pointer;
    transition: background-color 0.2s ease;
    text-decoration: none;
    color: inherit;
}

.conversation-item:hover {
    background: #f8f9fa;
}

.conversation-item:last-child {
    border-bottom: none;
}

.conversation-avatar {
    width: 60px;
    height: 60px;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    color: white;
    font-size: 24px;
    font-weight: 600;
    margin-right: 16px;
}

.conversation-info {
    flex: 1;
}

.conversation-name {
    font-size: 16px;
    font-weight: 600;
    color: #333;
    margin-bottom: 4px;
}

.conversation-username {
    font-size: 14px;
    color: #666;
    margin-bottom: 6px;
}

.conversation-last-message {
    font-size: 14px;
    color: #888;
    line-height: 1.4;
    overflow: hidden;
    text-overflow: ellipsis;
    white-space: nowrap;
}

.conversation-time {
    font-size: 12px;
    color: #999;
    text-align: right;
}

.conversation-meta {
    display: flex;
    flex-direction: column;
    align-items: flex-end;
    gap: 8px;
}

.unread-badge {
    background: #667eea;
    color: white;
    font-size: 11px;
    font-weight: 600;
    padding: 4px 8px;
    border-radius: 12px;
    min-width: 20px;
    text-align: center;
}

.empty-state {
    text-align: center;
    padding: 60px 20px;
    color: #666;
}

.empty-state i {
    font-size: 64px;
    color: #ccc;
    margin-bottom: 20px;
}

.empty-state h3 {
    font-size: 20px;
    margin-bottom: 10px;
    color: #333;
}

.empty-state p {
    font-size: 14px;
    line-height: 1.6;
}

.start-chatting-btn {
    display: inline-block;
    margin-top: 20px;
    padding: 12px 24px;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    text-decoration: none;
    border-radius: 25px;
    font-weight: 600;
    transition: all 0.3s ease;
}

.start-chatting-btn:hover {
    background: linear-gradient(135deg, #5a67d8 0%, #6b46a6 100%);
    transform: translateY(-2px);
}

.chat-header {
    display: flex;
    align-items: center;
    justify-content: space-between;
    margin-bottom: 30px;
}

.unread-count {
    background: #e74c3c;
    color: white;
    font-size: 12px;
    font-weight: 600;
    padding: 4px 8px;
    border-radius: 12px;
    margin-left: 10px;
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
        <div class="search-container">
            <input type="text" class="search-bar" placeholder="Search conversations...">
            <i class="fas fa-search search-icon"></i>
        </div>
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
            <% 
            Integer unreadCount = (Integer) request.getAttribute("unreadCount");
            if (unreadCount != null && unreadCount > 0) { 
            %>
                <span class="unread-count"><%= unreadCount %></span>
            <% } %>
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
    <div class="chat-container">
        <div class="chat-header">
            <h1 class="section-title">Your Conversations</h1>
        </div>
        
        <% 
        String errorMessage = (String) request.getAttribute("errorMessage");
        if (errorMessage != null) { 
        %>
            <div style="background: #f8d7da; color: #721c24; padding: 15px; border-radius: 8px; margin-bottom: 20px; text-align: center;">
                <i class="fas fa-exclamation-triangle"></i> <%= errorMessage %>
            </div>
        <% } %>
        
        <div class="conversations-list">
            <%
                List<ChatConversation> conversations = (List<ChatConversation>) request.getAttribute("conversations");
                SimpleDateFormat sdf = new SimpleDateFormat("MMM dd, HH:mm");
                
                if (conversations != null && !conversations.isEmpty()) {
                    for (ChatConversation conversation : conversations) {
                        String timeStr = "";
                        if (conversation.getLastMessageTime() != null) {
                            timeStr = sdf.format(conversation.getLastMessageTime());
                        } else if (conversation.getLastActivity() != null) {
                            timeStr = sdf.format(conversation.getLastActivity());
                        }
            %>
                <a href="ChatWith?chatWith=<%= conversation.getOtherUsername() %>" class="conversation-item">
                    <div class="conversation-avatar">
                        <%= conversation.getOtherUsername().substring(0, 1).toUpperCase() %>
                    </div>
                    <div class="conversation-info">
                        <div class="conversation-name"><%= conversation.getOtherFullName() %></div>
                        <div class="conversation-username">@<%= conversation.getOtherUsername() %></div>
                        <% if (conversation.getLastMessage() != null) { %>
                        <div class="conversation-last-message">
                            <%= conversation.getLastMessage().length() > 50 ? 
                                conversation.getLastMessage().substring(0, 50) + "..." : 
                                conversation.getLastMessage() %>
                        </div>
                        <% } else { %>
                        <div class="conversation-last-message">Start your conversation...</div>
                        <% } %>
                    </div>
                    <div class="conversation-meta">
                        <% if (!timeStr.isEmpty()) { %>
                        <div class="conversation-time"><%= timeStr %></div>
                        <% } %>
                    </div>
                </a>
            <% 
                }
                } else { 
            %>
                <div class="empty-state">
                    <i class="fas fa-comments"></i>
                    <h3>No conversations yet</h3>
                    <p>Start chatting with someone from the home page to see your conversations here.</p>
                    <a href="Home" class="start-chatting-btn">
                        <i class="fas fa-home"></i> Browse Profiles
                    </a>
                </div>
            <% 
                }
            %>
        </div>
    </div>
</div>

<script>
// Search functionality for conversations
document.addEventListener('DOMContentLoaded', function() {
    const searchBar = document.querySelector('.search-bar');
    
    if (searchBar) {
        searchBar.addEventListener('input', function() {
            const searchTerm = this.value.toLowerCase().trim();
            const conversations = document.querySelectorAll('.conversation-item');
            
            conversations.forEach((conversation) => {
                const name = conversation.querySelector('.conversation-name')?.textContent.toLowerCase() || '';
                const username = conversation.querySelector('.conversation-username')?.textContent.toLowerCase() || '';
                const lastMessage = conversation.querySelector('.conversation-last-message')?.textContent.toLowerCase() || '';
                
                const isMatch = searchTerm === '' || 
                               name.includes(searchTerm) || 
                               username.includes(searchTerm) ||
                               lastMessage.includes(searchTerm);
                
                conversation.style.display = isMatch ? 'flex' : 'none';
            });
        });
    }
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