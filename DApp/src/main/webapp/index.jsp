<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Welcome to Dating App</title>
<link rel="stylesheet" href="/DApp/styles/index.css">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap" rel="stylesheet">

</head>

<body>
<div class="floating-hearts" id="floatingHearts"></div>

<div class="container">
    <div class="logo-section">
        <div class="app-logo">
            <i class="fas fa-heart"></i>
        </div>
    </div>
    
    <div class="hero-section">
        <h1 class="main-title">Welcome To Dating Application</h1>
        <p class="hero-subtitle">
            Connect with meaningful relationships, discover genuine connections, and find your perfect match in a safe and professional environment.
        </p>
    </div>
    <div class="auth-section">
        <form action="Login.jsp" method="post" style="display: inline;">
            <button type="submit" class="auth-btn login-btn">
                <i class="fas fa-sign-in-alt"></i>
                Login
            </button>
        </form>
        
        <form action="SignUp.jsp" method="post" style="display: inline;">
            <button type="submit" class="auth-btn">
                <i class="fas fa-user-plus"></i>
                Sign Up
            </button>
        </form>
    </div>
   
    <div class="features-grid">
        <div class="feature-card">
            <div class="feature-icon">
                <i class="fas fa-shield-alt"></i>
            </div>
            <h3 class="feature-title">Safe & Secure</h3>
            <p class="feature-description">
                Your privacy and safety are our top priority. Advanced security measures protect your personal information and ensure authentic connections.
            </p>
        </div>
        
        <div class="feature-card">
            <div class="feature-icon">
                <i class="fas fa-users"></i>
            </div>
            <h3 class="feature-title">Quality Matches</h3>
            <p class="feature-description">
                Our advanced matching algorithm connects you with compatible partners based on your interests, values, and relationship preferences.
            </p>
        </div>
        
        <div class="feature-card">
            <div class="feature-icon">
                <i class="fas fa-comments"></i>
            </div>
            <h3 class="feature-title">Real Connections</h3>
            <p class="feature-description">
                Engage in meaningful conversations with verified profiles and build genuine relationships that matter.
            </p>
        </div>
    </div>
    
    
    
    
    <div class="disclaimer-section">
        <h3 class="disclaimer-title">
            <i class="fas fa-exclamation-triangle"></i>
            Important Guidelines
        </h3>
        <div class="disclaimer-content">
            <p>
                <span class="disclaimer-highlight">Age Restriction:</span> This platform is exclusively for users aged 18 and above. By using this service, you confirm that you meet this requirement.
            </p>
            <br>
            <p>
                <span class="disclaimer-highlight">Privacy Policy:</span> Sharing personal contact information including mobile numbers, Instagram IDs, Snapchat IDs, or any other social media handles within the chat feature is strictly prohibited and may result in immediate account suspension or permanent ban.
            </p>
            <br>
            <p>
                <span class="disclaimer-highlight">Community Standards:</span> We maintain a respectful environment. Users are expected to follow our community guidelines and treat all members with dignity and respect.
            </p>
        </div>
    </div>
</div>

<script>
// Enhanced floating hearts animation
function createFloatingHeart() {
    const heart = document.createElement('div');
    heart.className = 'heart';
    
    // Use different heart symbols for variety
    const heartSymbols = ['♥', '💖', '💕', '💘', '❤️', '💗'];
    heart.innerHTML = heartSymbols[Math.floor(Math.random() * heartSymbols.length)];
    
    heart.style.left = Math.random() * window.innerWidth + 'px';
    heart.style.animationDuration = (Math.random() * 6 + 10) + 's';
    heart.style.fontSize = (Math.random() * 10 + 16) + 'px';
    heart.style.animationDelay = Math.random() * 3 + 's';
    
    document.getElementById('floatingHearts').appendChild(heart);
    
    setTimeout(() => {
        if (heart.parentNode) {
            heart.remove();
        }
    }, 16000);
}

// Create hearts periodically
setInterval(createFloatingHeart, 3000);

// Add subtle parallax effect to floating hearts
window.addEventListener('scroll', () => {
    const scrolled = window.pageYOffset;
    const rate = scrolled * -0.5;
    document.getElementById('floatingHearts').style.transform = `translateY(${rate}px)`;
});

// Button click animations
document.querySelectorAll('.auth-btn').forEach(button => {
    button.addEventListener('click', function(e) {
        // Create ripple effect
        const ripple = document.createElement('span');
        const rect = this.getBoundingClientRect();
        const size = Math.max(rect.width, rect.height);
        const x = e.clientX - rect.left - size / 2;
        const y = e.clientY - rect.top - size / 2;
        
        ripple.style.width = ripple.style.height = size + 'px';
        ripple.style.left = x + 'px';
        ripple.style.top = y + 'px';
        ripple.classList.add('ripple');
        
        this.appendChild(ripple);
        
        setTimeout(() => {
            ripple.remove();
        }, 600);
    });
});

// Add ripple animation styles
const style = document.createElement('style');
style.textContent = `
.ripple {
    position: absolute;
    border-radius: 50%;
    background: rgba(255, 255, 255, 0.3);
    transform: scale(0);
    animation: ripple 0.6s linear;
    pointer-events: none;
}

@keyframes ripple {
    to {
        transform: scale(4);
        opacity: 0;
    }
}
`;
document.head.appendChild(style);

// Intersection Observer for animations
const observerOptions = {
    threshold: 0.1,
    rootMargin: '0px 0px -50px 0px'
};

const observer = new IntersectionObserver((entries) => {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            entry.target.style.opacity = '1';
            entry.target.style.transform = 'translateY(0)';
        }
    });
}, observerOptions);

// Observe feature cards for scroll animations
document.querySelectorAll('.feature-card').forEach(card => {
    card.style.opacity = '0';
    card.style.transform = 'translateY(30px)';
    card.style.transition = 'all 0.6s ease-out';
    observer.observe(card);
});
</script>

</body>
</html>