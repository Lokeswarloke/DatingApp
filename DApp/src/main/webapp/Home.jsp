<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*" %>
<%@ page import="com.datingapp.dto.UserProfile" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dating App</title>

<link rel="stylesheet" href="/DApp/styles/Home.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<style>
.profiles-container {
    position: relative;
    width: 100%;
    max-width: 1200px;
    margin: 0 auto;
    overflow: hidden;
    padding: 0 60px;
    height: 400px;
}

.profiles-scroll {
    display: flex;
    gap: 20px;
    transition: margin-left 0.3s ease;
    width: fit-content;
}

.profile-card {
    flex: 0 0 280px;
    width: 280px;
    height: 350px;
    background: white;
    border-radius: 16px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    display: flex;
    flex-direction: column;
    border: 1px solid #e1e5e9;
    position: relative; /* Added for better positioning */
}

.profile-content {
    flex: 1;
    padding: 20px;
    cursor: pointer;
}

.profile-content:hover {
    background: #f8f9fa;
}

.profile-actions {
    padding: 15px 20px;
    border-top: 1px solid #e1e5e9;
    position: relative; /* Ensure proper stacking */
    z-index: 10; /* Ensure button is clickable */
}

.chat-btn {
    width: 100%;
    padding: 12px 16px;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
    border-radius: 25px;
    font-size: 14px;
    font-weight: 600;
    cursor: pointer;
    display: flex;
    align-items: center;
    justify-content: center;
    gap: 8px;
    transition: all 0.3s ease; /* Added smooth transition */
}

.chat-btn:hover {
    background: linear-gradient(135deg, #5a67d8 0%, #6b46a6 100%);
    transform: translateY(-1px); /* Subtle hover effect */
    box-shadow: 0 4px 8px rgba(102, 126, 234, 0.3);
}

.chat-btn:active {
    transform: translateY(0); /* Button press effect */
}

.scroll-btn {
    position: absolute;
    top: 50%;
    transform: translateY(-50%);
    width: 50px;
    height: 50px;
    background: white;
    border: 2px solid #e1e5e9;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    font-size: 18px;
    color: #667eea;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    z-index: 100;
}

.scroll-btn:hover {
    background: #667eea;
    color: white;
}

.scroll-btn:disabled {
    opacity: 0.3;
    cursor: not-allowed;
}

.scroll-left {
    left: 10px;
}

.scroll-right {
    right: 10px;
}

.profile-name {
    font-size: 18px;
    font-weight: 600;
    color: #333;
    margin-bottom: 5px;
    text-align: center;
}

.profile-fullname {
    font-size: 14px;
    color: #666;
    margin-bottom: 8px;
    text-align: center;
    font-style: italic;
}

.profile-age {
    font-size: 14px;
    color: #555;
    margin-bottom: 12px;
    text-align: center;
    font-weight: 500;
}

.profile-info {
    font-size: 13px;
    color: #666;
    margin-bottom: 6px;
    line-height: 1.4;
}

.profile-info i {
    color: #667eea;
    width: 16px;
    margin-right: 8px;
}

.profile-bio {
    font-style: italic;
    font-size: 12px;
    color: #555;
    margin-top: 10px;
    padding: 8px 0;
    border-top: 1px solid #eee;
    line-height: 1.4;
}

/* Debug styles - Add temporary borders to see clickable areas */
.debug .profile-actions {
    border: 2px solid red !important;
}

.debug .chat-btn {
    border: 2px solid blue !important;
}

/* Filter Dropdown Styles */
.filter-dropdown {
    position: relative;
    display: inline-block;
}

.filter-btn {
    background: #f8f9fa;
    color: #666;
    border: 1px solid #e1e5e9;
    padding: 8px 16px;
    border-radius: 8px;
    font-size: 14px;
    font-weight: 500;
    cursor: pointer;
    display: flex;
    align-items: center;
    gap: 8px;
    transition: all 0.3s ease;
    text-decoration: none;
    min-width: 80px;
    justify-content: center;
}

.filter-btn:hover {
    background: #e9ecef;
    color: #495057;
    transform: translateY(-1px);
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
}

.filter-dropdown-content {
    display: none;
    position: absolute;
    top: 100%;
    right: 0;
    background: white;
    min-width: 320px;
    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.15);
    border-radius: 12px;
    z-index: 1000;
    padding: 20px;
    border: 1px solid #e1e5e9;
    margin-top: 8px;
}

.filter-dropdown.active .filter-dropdown-content {
    display: block;
}

.filter-group {
    margin-bottom: 20px;
}

.filter-group:last-child {
    margin-bottom: 0;
}

.filter-label {
    font-size: 14px;
    font-weight: 600;
    color: #333;
    margin-bottom: 8px;
    display: block;
}

.filter-select {
    width: 100%;
    padding: 10px 12px;
    border: 2px solid #e1e5e9;
    border-radius: 8px;
    font-size: 14px;
    background: white;
    cursor: pointer;
    transition: border-color 0.3s ease;
}

.filter-select:focus {
    outline: none;
    border-color: #667eea;
}

.location-search {
    width: 100%;
    padding: 10px 12px;
    border: 2px solid #e1e5e9;
    border-radius: 8px;
    font-size: 14px;
    background: white;
    transition: border-color 0.3s ease;
}

.location-search:focus {
    outline: none;
    border-color: #667eea;
}

.filter-actions {
    display: flex;
    gap: 10px;
    margin-top: 20px;
    padding-top: 15px;
    border-top: 1px solid #e1e5e9;
}

.apply-filter-btn {
    flex: 1;
    padding: 10px 16px;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 14px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
}

.apply-filter-btn:hover {
    background: linear-gradient(135deg, #5a67d8 0%, #6b46a6 100%);
}

.clear-filter-btn {
    flex: 1;
    padding: 10px 16px;
    background: #f8f9fa;
    color: #666;
    border: 2px solid #e1e5e9;
    border-radius: 8px;
    font-size: 14px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.3s ease;
}

.clear-filter-btn:hover {
    background: #e9ecef;
}

.filter-indicator {
    position: absolute;
    top: -5px;
    right: -5px;
    width: 12px;
    height: 12px;
    background: #ff4757;
    border-radius: 50%;
    display: none;
}

.filter-indicator.active {
    display: block;
}

/* Close dropdown when clicking outside */
.filter-overlay {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 100%;
    z-index: 999;
    display: none;
}

.filter-overlay.active {
    display: block;
}

/* Filter Status Display */
.filter-status {
    text-align: center;
    margin-bottom: 20px;
    color: #667eea;
    font-weight: 500;
    padding: 10px;
    background: #f8f9ff;
    border-radius: 8px;
    border: 1px solid #e1e8ff;
    display: none;
}

.filter-status.active {
    display: block;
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
            <input type="text" class="search-bar" placeholder="Search for someone special...">
            <i class="fas fa-search search-icon"></i>
        </div>
    </div>
    
    <div class="nav-buttons">
        <form action="Home" method="get">
            <button class="nav-btn active" title="Home">
                <i class="fas fa-home"></i>
                Home
            </button>
        </form>
        
        <form action="Chat" method="get">
            <button class="nav-btn" title="Messages">
                <i class="fas fa-messages"></i>
                Chat
            </button>
        </form>
        <form action="about.jsp" method="get">
        <button class="nav-btn" title="About Us">
            <i class="fas fa-info-circle"></i>
            About
        </button>
       </form>
        
        
        <!-- Filter Dropdown replacing the original filter button -->
        <div class="filter-dropdown" id="filterDropdown">
            <div class="filter-overlay" id="filterOverlay" onclick="closeFilterDropdown()"></div>
            <button class="nav-btn filter-btn" id="filterBtn" onclick="toggleFilterDropdown()" title="Filter Preferences">
                <i class="fas fa-sliders-h"></i>
                Filters
                <div class="filter-indicator" id="filterIndicator"></div>
            </button>
            
            <div class="filter-dropdown-content" id="filterContent">
                <form id="filterForm" action="Home" method="get">
                    <div class="filter-group">
                        <label class="filter-label">Age Range</label>
                        <select class="filter-select" name="filterAge" id="filterAge">
                            <option value="">All Ages</option>
                            <option value="18-20">18-20 years</option>
                            <option value="21-25">21-25 years</option>
                            <option value="26-30">26-30 years</option>
                            <option value="31-35">31-35 years</option>
                        </select>
                    </div>
                    
                    <div class="filter-group">
                        <label class="filter-label">Gender</label>
                        <select class="filter-select" name="filterGender" id="filterGender">
                            <option value="">All Genders</option>
                            <option value="male">Male</option>
                            <option value="female">Female</option>
                        </select>
                    </div>
                    
                    <div class="filter-group">
                        <label class="filter-label">Location</label>
                        <input type="text" class="location-search" name="filterLocation" id="filterLocation" 
                               placeholder="Search location..." 
                               value="<%= request.getAttribute("filterLocation") != null ? request.getAttribute("filterLocation") : "" %>">
                    </div>
                    
                    <div class="filter-actions">
                        <button type="submit" class="apply-filter-btn">
                            <i class="fas fa-filter"></i> Apply Filters
                        </button>
                        <button type="button" class="clear-filter-btn" onclick="clearFilters()">
                            <i class="fas fa-times"></i> Clear All
                        </button>
                    </div>
                </form>
            </div>
        </div>
        
        <form action="Logout" method="post">
            <button class="nav-btn logout-btn" title="Sign Out">
                <i class="fas fa-sign-out-alt"></i>
                Logout
            </button>
        </form>
    </div>
</div>

<div class="main-content">
    <h1 class="section-title">Discover Your Perfect Match</h1>
    <p class="section-subtitle">Connect with amazing people who share your interests and values</p>
    
    <% 
    String successMessage = (String) request.getAttribute("successMessage");
    if (successMessage != null) { 
    %>
        <div style="background: #d4edda; color: #155724; padding: 10px; border-radius: 5px; margin-bottom: 20px; text-align: center;">
            <%= successMessage %>
        </div>
    <% } %>
    
    <!-- Filter Status Display -->
    <div class="filter-status" id="filterStatus"></div>
    
    <div class="profiles-container">
        <button class="scroll-btn scroll-left" id="scrollLeftBtn" onclick="scrollLeft()">
            <i class="fas fa-chevron-left"></i>
        </button>
        
        <div class="profiles-scroll" id="profilesScroll">
            <%
                List<UserProfile> userProfiles = (List<UserProfile>) request.getAttribute("allusers");
                
                if (userProfiles != null && !userProfiles.isEmpty()) {
                    for (UserProfile user : userProfiles) {
            %>
                <div class="profile-card">
                    <div class="profile-content" onclick="viewProfile('<%= user.getUsername() %>')">
                        <div class="profile-name"><%= user.getUsername() %></div>
                        <div class="profile-fullname">(<%= user.getFullName() %>)</div>
                        <div class="profile-age"><%= user.getAge() %> years old • <%= user.getGender() %></div>
                        
                        <div class="profile-info">
                            <i class="fas fa-map-marker-alt"></i>
                            <%= user.getLocation() != null && !user.getLocation().trim().isEmpty() ? user.getLocation().replace("_", " ") : "Location not specified" %>
                        </div>
                        
                        <% if (user.getJob() != null && !user.getJob().trim().isEmpty()) { %>
                        <div class="profile-info">
                            <i class="fas fa-briefcase"></i>
                            <%= user.getJob().replace("_", " ") %>
                        </div>
                        <% } %>
                        
                        <% if (user.getHobbies() != null && !user.getHobbies().trim().isEmpty()) { %>
                        <div class="profile-info">
                            <i class="fas fa-heart"></i>
                            <%= user.getHobbies().replace("_", " ") %>
                        </div>
                        <% } %>
                        
                        <% if (user.getBio() != null && !user.getBio().trim().isEmpty()) { %>
                        <div class="profile-bio">
                            "<%= user.getBio().replace("_", " ") %>"
                        </div>
                        <% } %>
                    </div>
                    
                    <div class="profile-actions">
                        <form action="ChatWith" method="post" style="margin: 0;" onsubmit="return handleChatSubmit(event, '<%= user.getUsername() %>')">
                            <input type="hidden" name="chatWith" value="<%= user.getUsername() %>">
                            <button type="submit" class="chat-btn" title="Start Chat with <%= user.getUsername() %>">
                                <i class="fas fa-comment"></i>
                                Chat with <%= user.getUsername() %>
                            </button>
                        </form>
                    </div>
                </div>
            <% 
                }
                } else { 
            %>
                <div class="profile-card" style="text-align: center; padding: 40px;">
                    <div class="profile-content">
                        <div style="font-size: 48px; color: #ccc; margin-bottom: 20px;">
                            <i class="fas fa-heart-broken"></i>
                        </div>
                        <div class="profile-name" style="color: #666;">No profiles match your filters</div>
                        <div class="profile-age" style="color: #999;">Try adjusting your filter criteria!</div>
                    </div>
                </div>
            <% 
                }
            %>
        </div>
        
        <button class="scroll-btn scroll-right" id="scrollRightBtn" onclick="scrollRight()">
            <i class="fas fa-chevron-right"></i>
        </button>
    </div>
    
    <div class="stats-section">
        <div class="stat-item">
            <div class="stat-number">
                <% 
                List<UserProfile> userProfiles1 = (List<UserProfile>) request.getAttribute("allusers");
                    out.print(userProfiles1 != null ? userProfiles1.size() : 0);
                %>+
            </div>
            <div class="stat-label">Active Users</div>
        </div>
    </div>
</div>

<script>
let currentPosition = 0;
const cardWidth = 300; // 280px + 20px gap
const cardsVisible = 4; // Fixed number of visible cards

function scrollLeft() {
    const container = document.getElementById('profilesScroll');
    
    console.log('Scrolling left from position:', currentPosition);
    
    if (currentPosition > 0) {
        currentPosition--;
        const newMargin = -(currentPosition * cardWidth);
        container.style.marginLeft = newMargin + 'px';
        console.log('Scrolled left to position:', currentPosition, 'marginLeft:', newMargin);
    }
    
    updateButtons();
}

function scrollRight() {
    const container = document.getElementById('profilesScroll');
    const totalCards = container.children.length;
    const maxPosition = Math.max(0, totalCards - cardsVisible);
    
    console.log('Scrolling right from position:', currentPosition, 'max:', maxPosition);
    
    if (currentPosition < maxPosition) {
        currentPosition++;
        const newMargin = -(currentPosition * cardWidth);
        container.style.marginLeft = newMargin + 'px';
        console.log('Scrolled right to position:', currentPosition, 'marginLeft:', newMargin);
    }
    
    updateButtons();
}

function updateButtons() {
    const leftBtn = document.getElementById('scrollLeftBtn');
    const rightBtn = document.getElementById('scrollRightBtn');
    const container = document.getElementById('profilesScroll');
    const totalCards = container.children.length;
    const maxPosition = Math.max(0, totalCards - cardsVisible);
    
    // Update left button
    leftBtn.disabled = currentPosition <= 0;
    leftBtn.style.opacity = currentPosition <= 0 ? '0.3' : '1';
    
    // Update right button  
    rightBtn.disabled = currentPosition >= maxPosition || totalCards <= cardsVisible;
    rightBtn.style.opacity = (currentPosition >= maxPosition || totalCards <= cardsVisible) ? '0.3' : '1';
    
    console.log('Buttons updated - Position:', currentPosition, 'Max:', maxPosition, 'Total:', totalCards, 'Visible:', cardsVisible);
}

function viewProfile(userId) {
    console.log('Viewing profile for user:', userId);
}

// Enhanced chat button handler with debugging
function handleChatSubmit(event, username) {
    console.log('Chat button clicked for user:', username);
    
    // Add visual feedback
    const button = event.target.closest('.chat-btn');
    if (button) {
        button.style.background = 'linear-gradient(135deg, #4CAF50 0%, #45a049 100%)';
        button.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Connecting...';
        
        // Reset button after a delay if form submission fails
        setTimeout(() => {
            button.style.background = 'linear-gradient(135deg, #667eea 0%, #764ba2 100%)';
            button.innerHTML = '<i class="fas fa-comment"></i> Chat with ' + username;
        }, 3000);
    }
    
    // Allow the form to submit normally
    return true;
}

// Alternative click handler for debugging
function startChat(username) {
    console.log('Starting chat with:', username);
    
    // Method 1: Try form submission
    const form = document.createElement('form');
    form.method = 'POST';
    form.action = 'ChatWith';
    
    const input = document.createElement('input');
    input.type = 'hidden';
    input.name = 'chatWith';
    input.value = username;
    
    form.appendChild(input);
    document.body.appendChild(form);
    form.submit();
}

// Search functionality
document.addEventListener('DOMContentLoaded', function() {
    const searchBar = document.querySelector('.search-bar');
    
    if (searchBar) {
        searchBar.addEventListener('input', function() {
            const searchTerm = this.value.toLowerCase().trim();
            const profiles = document.querySelectorAll('.profile-card');
            
            profiles.forEach((profile) => {
                const name = profile.querySelector('.profile-name')?.textContent.toLowerCase() || '';
                const location = profile.querySelector('.profile-info')?.textContent.toLowerCase() || '';
                const fullName = profile.querySelector('.profile-fullname')?.textContent.toLowerCase() || '';
                
                const isMatch = searchTerm === '' || 
                               name.includes(searchTerm) || 
                               location.includes(searchTerm) ||
                               fullName.includes(searchTerm);
                
                profile.style.display = isMatch ? 'flex' : 'none';
            });
            
            // Reset scroll when searching
            currentPosition = 0;
            document.getElementById('profilesScroll').style.marginLeft = '0px';
            updateButtons();
        });
    }
    
    // Initialize buttons
    updateButtons();
    
    // Re-calculate on window resize
    window.addEventListener('resize', function() {
        currentPosition = 0;
        document.getElementById('profilesScroll').style.marginLeft = '0px';
        updateButtons();
    });

    // Debug: Log all chat buttons
    const chatButtons = document.querySelectorAll('.chat-btn');
    console.log('Found', chatButtons.length, 'chat buttons');
    
    // Add click event listeners for debugging
    chatButtons.forEach((btn, index) => {
        btn.addEventListener('click', function(e) {
            console.log(`Chat button ${index} clicked`, e);
        });
    });
    
    // Initialize filter functionality
    initializeFilters();
});

// ============ FILTER DROPDOWN FUNCTIONS ============

function toggleFilterDropdown() {
    const dropdown = document.getElementById('filterDropdown');
    const overlay = document.getElementById('filterOverlay');
    
    dropdown.classList.toggle('active');
    overlay.classList.toggle('active');
}

function closeFilterDropdown() {
    const dropdown = document.getElementById('filterDropdown');
    const overlay = document.getElementById('filterOverlay');
    
    dropdown.classList.remove('active');
    overlay.classList.remove('active');
}

function clearFilters() {
    // Clear all filter inputs
    document.getElementById('filterAge').value = '';
    document.getElementById('filterGender').value = '';
    document.getElementById('filterLocation').value = '';
    
    // Submit form to clear filters
    document.getElementById('filterForm').submit();
}

function initializeFilters() {
    // Set filter values from server if they exist
    const filterAge = '<%= request.getAttribute("filterAge") != null ? request.getAttribute("filterAge") : "" %>';
    const filterGender = '<%= request.getAttribute("filterGender") != null ? request.getAttribute("filterGender") : "" %>';
    
    if (filterAge && filterAge !== 'null' && filterAge !== '') {
        document.getElementById('filterAge').value = filterAge;
    }
    
    if (filterGender && filterGender !== 'null' && filterGender !== '') {
        document.getElementById('filterGender').value = filterGender;
    }
    
    // Add event listeners for filter changes
    ['filterAge', 'filterGender', 'filterLocation'].forEach(id => {
        const element = document.getElementById(id);
        if (element) {
            element.addEventListener('change', updateFilterIndicator);
            element.addEventListener('input', updateFilterIndicator);
        }
    });
    
    // Close dropdown when clicking outside
    document.addEventListener('click', function(event) {
        const dropdown = document.getElementById('filterDropdown');
        if (!dropdown.contains(event.target)) {
            closeFilterDropdown();
        }
    });
    
    // Update indicator and status on page load
    updateFilterIndicator();
}

function updateFilterIndicator() {
    const indicator = document.getElementById('filterIndicator');
    const statusDiv = document.getElementById('filterStatus');
    const age = document.getElementById('filterAge').value;
    const gender = document.getElementById('filterGender').value;
    const location = document.getElementById('filterLocation').value;
    
    const hasFilters = (age !== '') || (gender !== '') || (location !== '');
    
    if (hasFilters) {
        indicator.classList.add('active');
        updateFilterStatus();
    } else {
        indicator.classList.remove('active');
        statusDiv.classList.remove('active');
    }
}

function updateFilterStatus() {
    const statusDiv = document.getElementById('filterStatus');
    const age = document.getElementById('filterAge').value;
    const gender = document.getElementById('filterGender').value;
    const location = document.getElementById('filterLocation').value;
    
    let filters = [];
    
    if (age !== '') {
        filters.push('Age: ' + age + ' years');
    }
    
    if (gender !== '') {
        filters.push('Gender: ' + gender.charAt(0).toUpperCase() + gender.slice(1));
    }
    
    if (location !== '') {
        filters.push('Location: ' + location);
    }
    
    if (filters.length > 0) {
        statusDiv.innerHTML = '<i class="fas fa-filter"></i> Active Filters: ' + filters.join(' | ');
        statusDiv.classList.add('active');
    } else {
        statusDiv.classList.remove('active');
    }
}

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

// Keyboard navigation - Prevent interference with form submission
document.addEventListener('keydown', function(e) {
    // Only handle arrow keys if not focused on a form element
    if (document.activeElement.tagName === 'BUTTON' || 
        document.activeElement.tagName === 'INPUT') {
        return;
    }
    
    if (e.key === 'ArrowLeft') {
        e.preventDefault();
        scrollLeft();
    } else if (e.key === 'ArrowRight') {
        e.preventDefault();
        scrollRight();
    } else if (e.key === 'Escape') {
        closeFilterDropdown();
    }
});

// Debug function to test chat functionality
function testChatButton() {
    console.log('Testing chat button functionality...');
    const firstChatBtn = document.querySelector('.chat-btn');
    if (firstChatBtn) {
        console.log('First chat button found:', firstChatBtn);
        firstChatBtn.click();
    } else {
        console.log('No chat buttons found');
    }
}

// Add to window for console debugging
window.testChatButton = testChatButton;
window.startChat = startChat;
</script>

</body>
</html>