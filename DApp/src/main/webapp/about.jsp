<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>HeartConnect - About Us</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        :root {
            --primary-black: #0d0d0d;
            --secondary-black: #1a1a1a;
            --accent-purple: #6b46c1;
            --accent-pink: #ec4899;
            --heart-red: #ef4444;
            --text-primary: #ffffff;
            --text-secondary: #a1a1aa;
            --card-bg: rgba(255, 255, 255, 0.08);
            --border-color: rgba(255, 255, 255, 0.12);
            --shadow-light: rgba(107, 70, 193, 0.2);
            --shadow-dark: rgba(0, 0, 0, 0.4);
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, sans-serif;
            background: linear-gradient(135deg, var(--primary-black) 0%, #1e1e2e 50%, #2d1b3d 100%);
            min-height: 100vh;
            color: var(--text-primary);
            overflow-x: hidden;
            font-weight: 400;
            line-height: 1.6;
        }

        /* Navigation Styles */
        .navbar {
            background: var(--card-bg);
            backdrop-filter: blur(20px);
            padding: 1rem 2rem;
            box-shadow: 0 8px 32px var(--shadow-dark);
            position: sticky;
            top: 0;
            z-index: 1000;
            border-bottom: 1px solid var(--border-color);
        }

        .nav-container {
            display: flex;
            justify-content: space-between;
            align-items: center;
            max-width: 1200px;
            margin: 0 auto;
        }

        .logo {
            font-size: 1.8rem;
            font-weight: 700;
            color: var(--text-primary);
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .logo i {
            color: var(--heart-red);
            filter: drop-shadow(0 2px 8px rgba(239, 68, 68, 0.3));
        }

        .nav-btn {
            background: linear-gradient(135deg, var(--accent-purple), var(--accent-pink));
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 12px;
            cursor: pointer;
            font-size: 14px;
            font-weight: 600;
            transition: all 0.3s ease;
            box-shadow: 0 4px 20px var(--shadow-light);
            display: flex;
            align-items: center;
            gap: 8px;
            text-decoration: none;
        }

        .nav-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 30px var(--shadow-light);
        }

        .nav-btn:active {
            transform: translateY(0);
        }

        .nav-btn i {
            font-size: 16px;
            width: 16px;
        }

        /* Floating Hearts Background */
        .floating-hearts {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            pointer-events: none;
            z-index: 1;
            overflow: hidden;
        }

        .heart {
            position: absolute;
            color: var(--heart-red);
            font-size: 18px;
            animation: float 12s infinite linear;
            opacity: 0.08;
        }

        /* About Page Content */
        .about-container {
            position: relative;
            width: 100%;
            max-width: 1200px;
            margin: 0 auto;
            padding: 60px 20px;
            z-index: 10;
        }

        .hero-section {
            text-align: center;
            margin-bottom: 80px;
            animation: fadeInUp 0.8s ease-out;
        }

        .hero-title {
            font-size: 64px;
            font-weight: 700;
            margin-bottom: 24px;
            background: linear-gradient(135deg, var(--accent-purple), var(--accent-pink));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            letter-spacing: -0.02em;
            filter: drop-shadow(0 4px 12px rgba(107, 70, 193, 0.3));
        }

        .hero-subtitle {
            font-size: 20px;
            color: var(--text-secondary);
            margin-bottom: 40px;
            line-height: 1.6;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
        }

        .content-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 32px;
            margin-bottom: 80px;
        }

        .feature-card {
            background: var(--card-bg);
            backdrop-filter: blur(20px);
            border-radius: 20px;
            padding: 40px 32px;
            border: 1px solid var(--border-color);
            box-shadow: 0 8px 32px var(--shadow-dark);
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .feature-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, rgba(107, 70, 193, 0.05), rgba(236, 72, 153, 0.05));
            opacity: 0;
            transition: opacity 0.4s ease;
        }

        .feature-card:hover::before {
            opacity: 1;
        }

        .feature-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 60px var(--shadow-dark);
            border-color: rgba(107, 70, 193, 0.3);
        }

        .feature-icon {
            font-size: 48px;
            background: linear-gradient(135deg, var(--accent-purple), var(--accent-pink));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 24px;
            display: block;
            filter: drop-shadow(0 2px 8px rgba(107, 70, 193, 0.3));
        }

        .feature-title {
            font-size: 24px;
            font-weight: 600;
            color: var(--text-primary);
            margin-bottom: 16px;
            letter-spacing: -0.01em;
        }

        .feature-description {
            color: var(--text-secondary);
            line-height: 1.6;
            font-size: 16px;
        }

        /* Stats Section */
        .stats-section {
            background: var(--card-bg);
            backdrop-filter: blur(20px);
            padding: 60px 40px;
            border-radius: 24px;
            box-shadow: 0 20px 60px var(--shadow-dark);
            border: 1px solid var(--border-color);
            margin-bottom: 80px;
            position: relative;
            overflow: hidden;
        }

        .stats-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, rgba(107, 70, 193, 0.03), rgba(236, 72, 153, 0.03));
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 40px;
            position: relative;
            z-index: 2;
        }

        .stat-item {
            text-align: center;
        }

        .stat-number {
            font-size: 48px;
            font-weight: 700;
            background: linear-gradient(135deg, var(--accent-purple), var(--accent-pink));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            display: block;
            margin-bottom: 12px;
            letter-spacing: -0.02em;
        }

        .stat-label {
            font-size: 16px;
            color: var(--text-secondary);
            font-weight: 500;
        }

        /* Mission Section */
        .mission-section {
            background: var(--card-bg);
            backdrop-filter: blur(20px);
            padding: 60px 40px;
            border-radius: 24px;
            box-shadow: 0 20px 60px var(--shadow-dark);
            border: 1px solid var(--border-color);
            margin-bottom: 80px;
            text-align: center;
        }

        .mission-title {
            font-size: 32px;
            font-weight: 700;
            color: var(--text-primary);
            margin-bottom: 24px;
            letter-spacing: -0.01em;
        }

        .mission-text {
            font-size: 18px;
            color: var(--text-secondary);
            line-height: 1.7;
            max-width: 800px;
            margin: 0 auto;
        }

        /* CTA Section */
        .cta-section {
            text-align: center;
            background: var(--card-bg);
            backdrop-filter: blur(20px);
            padding: 60px 40px;
            border-radius: 24px;
            box-shadow: 0 20px 60px var(--shadow-dark);
            border: 1px solid var(--border-color);
            position: relative;
            overflow: hidden;
        }

        .cta-section::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: linear-gradient(135deg, rgba(107, 70, 193, 0.05), rgba(236, 72, 153, 0.05));
        }

        .cta-title {
            font-size: 32px;
            font-weight: 700;
            color: var(--text-primary);
            margin-bottom: 16px;
            position: relative;
            z-index: 2;
            letter-spacing: -0.01em;
        }

        .cta-description {
            color: var(--text-secondary);
            margin-bottom: 40px;
            font-size: 18px;
            line-height: 1.6;
            position: relative;
            z-index: 2;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
        }

        .cta-button {
            background: linear-gradient(135deg, var(--accent-purple), var(--accent-pink));
            color: white;
            border: none;
            padding: 18px 32px;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            display: inline-flex;
            align-items: center;
            gap: 12px;
            transition: all 0.4s cubic-bezier(0.4, 0, 0.2, 1);
            position: relative;
            z-index: 2;
            box-shadow: 0 8px 30px var(--shadow-light);
            overflow: hidden;
        }

        .cta-button::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
            transition: left 0.6s ease;
        }

        .cta-button:hover::before {
            left: 100%;
        }

        .cta-button:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 40px rgba(107, 70, 193, 0.6);
        }

        .cta-button:active {
            transform: translateY(-1px);
        }

        .cta-button i {
            font-size: 18px;
            width: 18px;
        }

        /* Form styles */
        .nav-form, .cta-form {
            display: inline-block;
        }

        /* Animations */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes float {
            0% {
                transform: translateY(100vh) rotate(0deg);
                opacity: 0;
            }
            10% {
                opacity: 0.08;
            }
            90% {
                opacity: 0.08;
            }
            100% {
                transform: translateY(-100px) rotate(360deg);
                opacity: 0;
            }
        }

        @keyframes pulse {
            0%, 100% {
                transform: scale(1);
            }
            50% {
                transform: scale(1.05);
            }
        }

        /* Values Section */
        .values-section {
            margin-bottom: 80px;
        }

        .values-title {
            text-align: center;
            font-size: 40px;
            font-weight: 700;
            color: var(--text-primary);
            margin-bottom: 60px;
            letter-spacing: -0.01em;
        }

        .values-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 24px;
        }

        .value-item {
            background: var(--card-bg);
            backdrop-filter: blur(20px);
            border-radius: 16px;
            padding: 32px 24px;
            border: 1px solid var(--border-color);
            box-shadow: 0 8px 32px var(--shadow-dark);
            text-align: center;
            transition: all 0.3s ease;
        }

        .value-item:hover {
            transform: translateY(-4px);
            border-color: rgba(107, 70, 193, 0.3);
        }

        .value-icon {
            font-size: 32px;
            background: linear-gradient(135deg, var(--accent-purple), var(--accent-pink));
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 16px;
        }

        .value-name {
            font-size: 18px;
            font-weight: 600;
            color: var(--text-primary);
            margin-bottom: 8px;
        }

        .value-desc {
            font-size: 14px;
            color: var(--text-secondary);
            line-height: 1.5;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .hero-title {
                font-size: 48px;
            }
            
            .about-container {
                padding: 40px 15px;
            }
            
            .navbar {
                padding: 15px 20px;
            }
            
            .feature-card {
                padding: 32px 24px;
            }

            .stats-section, .mission-section, .cta-section {
                padding: 40px 24px;
            }

            .values-grid {
                grid-template-columns: 1fr;
            }

            .cta-button {
                width: 100%;
                max-width: 280px;
            }
        }

        @media (max-width: 480px) {
            .hero-title {
                font-size: 36px;
            }

            .hero-subtitle {
                font-size: 16px;
            }

            .feature-card {
                padding: 24px 20px;
            }

            .stats-section, .mission-section, .cta-section {
                padding: 32px 20px;
                border-radius: 16px;
            }

            .stat-number {
                font-size: 36px;
            }

            .mission-title, .cta-title {
                font-size: 24px;
            }

            .values-title {
                font-size: 28px;
            }
        }
    </style>
</head>
<body>
    <!-- Floating Hearts Background -->
    <div class="floating-hearts" id="hearts-container"></div>

    <!-- Navigation -->
    <nav class="navbar">
        <div class="nav-container">
            <a href="index.jsp" class="logo">
                <i class="fas fa-heart"></i>Dating App
            </a>
            
            <form action="Home" method="GET" class="nav-form">
                <button type="submit" class="nav-btn" title="Login">
                    <i class="fas fa-sign-in-alt"></i>
                    Home
                </button>
            </form>
        </div>
    </nav>

    <!-- About Page Content -->
    <div class="about-container">
        <!-- Hero Section -->
        <section class="hero-section">
            <h1 class="hero-title">About Dating App</h1>
            <p class="hero-subtitle">
                Redefining modern dating through authentic connections, advanced technology, 
                and a commitment to helping people find genuine love.
            </p>
        </section>

        <!-- Mission Section -->
        <section class="mission-section">
            <h2 class="mission-title">Our Mission</h2>
            <p class="mission-text">
                At Dating App, we believe everyone deserves to find their perfect match. We've created 
                a platform that prioritizes meaningful relationships over casual encounters, using 
                cutting-edge AI and psychology-based matching to connect hearts that truly belong together. 
                Our goal is simple: to help you find not just a date, but your life partner.
            </p>
        </section>

        <!-- Features Grid -->
        <div class="content-grid">
            <div class="feature-card">
                <i class="fas fa-brain feature-icon"></i>
                <h3 class="feature-title">AI-Powered Matching</h3>
                <p class="feature-description">
                    Our proprietary algorithm analyzes 47 compatibility factors including personality traits, 
                    values, lifestyle preferences, and communication styles to find your ideal match with 
                    unprecedented accuracy.
                </p>
            </div>

            <div class="feature-card">
                <i class="fas fa-shield-alt feature-icon"></i>
                <h3 class="feature-title">Premium Safety</h3>
                <p class="feature-description">
                    Advanced ID verification, real-time photo authentication, AI-powered scam detection, 
                    and 24/7 human moderation ensure you meet only genuine, verified individuals.
                </p>
            </div>

            <div class="feature-card">
                <i class="fas fa-video feature-icon"></i>
                <h3 class="feature-title">Virtual Dating</h3>
                <p class="feature-description">
                    Break the ice with virtual dates, interactive games, and guided conversation starters. 
                    Get to know each other deeply before meeting in person.
                </p>
            </div>

            <div class="feature-card">
                <i class="fas fa-crown feature-icon"></i>
                <h3 class="feature-title">Premium Experience</h3>
                <p class="feature-description">
                    Enjoy an ad-free experience with unlimited likes, advanced filters, read receipts, 
                    and priority customer support. Love shouldn't have limits.
                </p>
            </div>
        </div>

        <!-- Values Section -->
        <section class="values-section">
            <h2 class="values-title">Our Values</h2>
            <div class="values-grid">
                <div class="value-item">
                    <i class="fas fa-heart value-icon"></i>
                    <h4 class="value-name">Authenticity</h4>
                    <p class="value-desc">We encourage genuine self-expression and honest connections</p>
                </div>
                <div class="value-item">
                    <i class="fas fa-users value-icon"></i>
                    <h4 class="value-name">Inclusivity</h4>
                    <p class="value-desc">Love knows no boundaries - we welcome everyone</p>
                </div>
                <div class="value-item">
                    <i class="fas fa-lock value-icon"></i>
                    <h4 class="value-name">Privacy</h4>
                    <p class="value-desc">Your personal information is sacred and always protected</p>
                </div>
                <div class="value-item">
                    <i class="fas fa-rocket value-icon"></i>
                    <h4 class="value-name">Innovation</h4>
                    <p class="value-desc">Constantly evolving to serve you better</p>
                </div>
            </div>
        </section>

        <!-- Stats Section -->
       

        <!-- Call to Action -->
        <section class="cta-section">
            <h2 class="cta-title">Your Love Story Starts Here</h2>
            <p class="cta-description">
                Join millions of singles who trust HeartConnect to find their soulmate. 
                Advanced matching, genuine connections, lasting relationships.
            </p>
            <form action="Home" method="GET" class="cta-form">
                <button type="submit" class="cta-button">
                    <i class="fas fa-heart"></i> Find Your Match Today
                </button>
            </form>
        </section>
    </div>

    <script>
        // Create floating hearts animation
        function createFloatingHearts() {
            const heartsContainer = document.getElementById('hearts-container');
            const heartSymbols = ['♥', '♡', '💜', '💙'];
            
            setInterval(() => {
                if (document.querySelectorAll('.heart').length < 15) {
                    const heart = document.createElement('div');
                    heart.className = 'heart';
                    heart.innerHTML = heartSymbols[Math.floor(Math.random() * heartSymbols.length)];
                    heart.style.left = Math.random() * 100 + '%';
                    heart.style.animationDuration = (Math.random() * 8 + 10) + 's';
                    heart.style.fontSize = (Math.random() * 10 + 15) + 'px';
                    heartsContainer.appendChild(heart);
                    
                    // Remove heart after animation
                    setTimeout(() => {
                        if (heart.parentNode) {
                            heart.parentNode.removeChild(heart);
                        }
                    }, 12000);
                }
            }, 1500);
        }

        // Animate elements on scroll
        function animateOnScroll() {
            const elements = document.querySelectorAll('.feature-card, .stats-section, .mission-section, .cta-section');
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        entry.target.style.opacity = '1';
                        entry.target.style.transform = 'translateY(0)';
                    }
                });
            }, { threshold: 0.1 });

            elements.forEach(element => {
                element.style.opacity = '0';
                element.style.transform = 'translateY(40px)';
                element.style.transition = 'opacity 0.8s ease, transform 0.8s ease';
                observer.observe(element);
            });
        }

        // Counter animation for stats
        function animateCounters() {
            const counters = document.querySelectorAll('.stat-number');
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting && !entry.target.classList.contains('counted')) {
                        entry.target.classList.add('counted');
                        const target = entry.target;
                        const text = target.textContent;
                        const number = parseFloat(text.replace(/[^\d.]/g, ''));
                        const suffix = text.replace(/[\d.]/g, '');
                        let current = 0;
                        const increment = number / 60;
                        
                        const timer = setInterval(() => {
                            current += increment;
                            if (current >= number) {
                                current = number;
                                clearInterval(timer);
                            }
                            
                            if (number >= 1000000) {
                                target.textContent = (current / 1000000).toFixed(1) + 'M' + suffix.replace(/[\d.M]/g, '');
                            } else if (number >= 1000) {
                                target.textContent = (current / 1000).toFixed(0) + 'K' + suffix.replace(/[\d.K]/g, '');
                            } else {
                                target.textContent = current.toFixed(1) + suffix.replace(/[\d.]/g, '');
                            }
                        }, 16);
                    }
                });
            }, { threshold: 0.5 });
            
            counters.forEach(counter => observer.observe(counter));
        }

        // Initialize all animations
        document.addEventListener('DOMContentLoaded', function() {
            createFloatingHearts();
            animateOnScroll();
            animateCounters();

            // Add click analytics
            document.querySelectorAll('.nav-btn, .cta-button').forEach(button => {
                button.addEventListener('click', function(e) {
                    // Add ripple effect
                    const ripple = document.createElement('span');
                    const rect = this.getBoundingClientRect();
                    const size = Math.max(rect.width, rect.height);
                    const x = e.clientX - rect.left - size / 2;
                    const y = e.clientY - rect.top - size / 2;
                    
                    ripple.style.width = ripple.style.height = size + 'px';
                    ripple.style.left = x + 'px';
                    ripple.style.top = y + 'px';
                    ripple.style.position = 'absolute';
                    ripple.style.borderRadius = '50%';
                    ripple.style.background = 'rgba(255, 255, 255, 0.3)';
                    ripple.style.transform = 'scale(0)';
                    ripple.style.animation = 'ripple 0.6s ease-out';
                    ripple.style.pointerEvents = 'none';
                    
                    this.style.position = 'relative';
                    this.style.overflow = 'hidden';
                    this.appendChild(ripple);
                    
                    setTimeout(() => {
                        ripple.remove();
                    }, 600);
                    
                    console.log('Navigation clicked:', this.getAttribute('title') || 'CTA Button');
                });
            });
        });

        // Add ripple animation CSS
        const style = document.createElement('style');
        style.textContent = `
            @keyframes ripple {
                to {
                    transform: scale(4);
                    opacity: 0;
                }
            }
        `;
        document.head.appendChild(style);
    </script>
</body>
</html>