<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Join LoveConnect - Sign Up</title>
    <link rel="stylesheet" href="/DApp/styles/SignUp.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
 
</head>
<body>
    <!-- Floating Hearts Background -->
    <div class="floating-hearts" id="floatingHearts"></div>

    <div class="container">
        <!-- Logo Section -->
        <div class="logo-section">
            <div class="app-logo">
                <i class="fas fa-heart"></i>
            </div>
        </div>

        <!-- Header -->
        <div class="signup-header">
            <h1 class="main-title">Join LoveConnect</h1>
            <p class="subtitle">Create your account and find your perfect match</p>
        </div>

        <!-- Sign Up Form -->
        <form class="signup-form" action="SignUp" method="post" id="signupForm" novalidate>
            <!-- Username -->
            <div class="form-group">
                <label for="username" class="form-label">
                    <i class="fas fa-user"></i> Username
                </label>
                <input 
                    type="text" 
                    id="username" 
                    name="username" 
                    class="form-input" 
                    placeholder="Choose a unique username"
                    required
                    minlength="3"
                    maxlength="20"
                >
                <div class="validation-message" id="usernameError"></div>
            </div>

            <!-- Full Name -->
            <div class="form-group">
                <label for="fullname" class="form-label">
                    <i class="fas fa-id-card"></i> Full Name
                </label>
                <input 
                    type="text" 
                    id="fullname" 
                    name="fullname" 
                    class="form-input" 
                    placeholder="Enter your full name"
                    required
                    minlength="2"
                >
                <div class="validation-message" id="fullnameError"></div>
            </div>

            <!-- Phone & Age Row -->
            <div class="form-row">
                <div class="form-group">
                    <label for="phone" class="form-label">
                        <i class="fas fa-phone"></i> Phone
                    </label>
                    <input 
                        type="tel" 
                        id="phone" 
                        name="phone" 
                        class="form-input" 
                        placeholder="Phone number"
                        required
                        pattern="[0-9]{10}"
                    >
                    <div class="validation-message" id="phoneError"></div>
                </div>

                <div class="form-group">
                    <label for="age" class="form-label">
                        <i class="fas fa-birthday-cake"></i> Age
                    </label>
                    <input 
                        type="number" 
                        id="age" 
                        name="age" 
                        class="form-input" 
                        placeholder="Your age"
                        required
                        min="18"
                        max="100"
                    >
                    <div class="validation-message" id="ageError"></div>
                </div>
            </div>

            <!-- Email -->
            <div class="form-group">
                <label for="email" class="form-label">
                    <i class="fas fa-envelope"></i> Email Address
                </label>
                <input 
                    type="email" 
                    id="email" 
                    name="email" 
                    class="form-input" 
                    placeholder="your@email.com"
                    required
                >
                <div class="validation-message" id="emailError"></div>
            </div>

            <!-- Gender -->
            <div class="form-group">
                <label for="gender" class="form-label">
                    <i class="fas fa-venus-mars"></i> Gender
                </label>
                <select id="gender" name="gender" class="form-select" required>
                    <option value="">Select your gender</option>
                    <option value="Male">Male</option>
                    <option value="Female">Female</option>
                    <option value="Other">Other</option>
                    <option value="Prefer not to say">Prefer not to say</option>
                </select>
                <div class="validation-message" id="genderError"></div>
            </div>

            <!-- Password -->
            <div class="form-group">
                <label for="password" class="form-label">
                    <i class="fas fa-lock"></i> Password
                </label>
                <input 
                    type="password" 
                    id="password" 
                    name="password" 
                    class="form-input" 
                    placeholder="Create a strong password"
                    required
                    minlength="8"
                >
                <div class="password-strength" id="passwordStrength">
                    <div class="password-strength-bar" id="strengthBar"></div>
                </div>
                <div class="validation-message" id="passwordError"></div>
            </div>

            <!-- Confirm Password -->
            <div class="form-group">
                <label for="conpassword" class="form-label">
                    <i class="fas fa-lock-check"></i> Confirm Password
                </label>
                <input 
                    type="password" 
                    id="conpassword" 
                    name="conpassword" 
                    class="form-input" 
                    placeholder="Confirm your password"
                    required
                >
                <div class="validation-message" id="conpasswordError"></div>
            </div>

            <!-- Submit Button -->
            <button type="submit" class="submit-btn" id="submitBtn">
                <i class="fas fa-heart"></i> Create My Account
            </button>
        </form>

        <!-- Login Link -->
        <div class="login-link">
            <p>Already have an account? <a href="Login.jsp">Sign in here</a></p>
        </div>
    </div>

    <script>
        // Floating hearts animation
        function createFloatingHearts() {
            const heartsContainer = document.getElementById('floatingHearts');
            const heartSymbols = ['❤️', '💖', '💕', '💗', '💓', '💝'];
            
            setInterval(() => {
                if (Math.random() < 0.1) {
                    const heart = document.createElement('div');
                    heart.className = 'heart';
                    heart.textContent = heartSymbols[Math.floor(Math.random() * heartSymbols.length)];
                    heart.style.left = Math.random() * 100 + '%';
                    heart.style.animationDuration = (Math.random() * 10 + 10) + 's';
                    heartsContainer.appendChild(heart);
                    
                    setTimeout(() => {
                        if (heart.parentNode) {
                            heart.parentNode.removeChild(heart);
                        }
                    }, 20000);
                }
            }, 1000);
        }

        // Password strength checker
        function checkPasswordStrength(password) {
            const strength = document.getElementById('passwordStrength');
            const bar = document.getElementById('strengthBar');
            
            if (password.length === 0) {
                strength.classList.remove('visible');
                return;
            }
            
            strength.classList.add('visible');
            
            let score = 0;
            if (password.length >= 8) score++;
            if (password.match(/[a-z]/)) score++;
            if (password.match(/[A-Z]/)) score++;
            if (password.match(/[0-9]/)) score++;
            if (password.match(/[^a-zA-Z0-9]/)) score++;
            
            bar.className = 'password-strength-bar';
            if (score <= 2) {
                bar.classList.add('strength-weak');
            } else if (score <= 4) {
                bar.classList.add('strength-medium');
            } else {
                bar.classList.add('strength-strong');
            }
        }

        // Form validation
        function showValidation(fieldId, message, isError = true) {
            const field = document.getElementById(fieldId + 'Error');
            field.textContent = message;
            field.className = `validation-message ${isError ? 'validation-error' : 'validation-success'}`;
            field.classList.add('show');
            
            if (!isError) {
                setTimeout(() => {
                    field.classList.remove('show');
                }, 3000);
            }
        }

        function clearValidation(fieldId) {
            const field = document.getElementById(fieldId + 'Error');
            field.classList.remove('show');
        }

        function validateField(fieldId, value) {
            clearValidation(fieldId);
            
            switch(fieldId) {
                case 'username':
                    if (!value) return showValidation(fieldId, 'Username is required');
                    if (value.length < 3) return showValidation(fieldId, 'Username must be at least 3 characters');
                    if (value.length > 20) return showValidation(fieldId, 'Username must be less than 20 characters');
                    if (!/^[a-zA-Z0-9_]+$/.test(value)) return showValidation(fieldId, 'Username can only contain letters, numbers, and underscores');
                    break;
                
                case 'fullname':
                    if (!value) return showValidation(fieldId, 'Full name is required');
                    if (value.length < 2) return showValidation(fieldId, 'Full name must be at least 2 characters');
                    if (!/^[a-zA-Z\s]+$/.test(value)) return showValidation(fieldId, 'Full name can only contain letters and spaces');
                    break;
                
                case 'phone':
                    if (!value) return showValidation(fieldId, 'Phone number is required');
                    if (!/^[0-9]{10}$/.test(value.replace(/\D/g, ''))) return showValidation(fieldId, 'Please enter a valid 10-digit phone number');
                    break;
                
                case 'email':
                    if (!value) return showValidation(fieldId, 'Email is required');
                    if (!/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(value)) return showValidation(fieldId, 'Please enter a valid email address');
                    break;
                
                case 'age':
                    if (!value) return showValidation(fieldId, 'Age is required');
                    const age = parseInt(value);
                    if (age < 18) return showValidation(fieldId, 'You must be at least 18 years old');
                    if (age > 100) return showValidation(fieldId, 'Please enter a valid age');
                    break;
                
                case 'gender':
                    if (!value) return showValidation(fieldId, 'Please select your gender');
                    break;
                
                case 'password':
                    if (!value) return showValidation(fieldId, 'Password is required');
                    if (value.length < 8) return showValidation(fieldId, 'Password must be at least 8 characters long');
                    if (!/(?=.*[a-z])(?=.*[A-Z])(?=.*\d)/.test(value)) {
                        return showValidation(fieldId, 'Password must contain at least one uppercase, lowercase, and number');
                    }
                    break;
                
                case 'conpassword':
                    const password = document.getElementById('password').value;
                    if (!value) return showValidation(fieldId, 'Please confirm your password');
                    if (value !== password) return showValidation(fieldId, 'Passwords do not match');
                    break;
            }
            return true;
        }

        // Event listeners
        document.addEventListener('DOMContentLoaded', function() {
            createFloatingHearts();
            
            // Password strength checking
            document.getElementById('password').addEventListener('input', function() {
                checkPasswordStrength(this.value);
                if (this.value) validateField('password', this.value);
            });
            
            // Real-time validation for all fields
            const fields = ['username', 'fullname', 'phone', 'email', 'age', 'gender', 'password', 'conpassword'];
            fields.forEach(fieldId => {
                const field = document.getElementById(fieldId);
                if (field) {
                    field.addEventListener('blur', function() {
                        validateField(fieldId, this.value);
                    });
                    
                    if (fieldId === 'conpassword') {
                        field.addEventListener('input', function() {
                            if (this.value) validateField(fieldId, this.value);
                        });
                    }
                }
            });
            
            // Form submission
            document.getElementById('signupForm').addEventListener('submit', function(e) {
                e.preventDefault();
                
                let isValid = true;
                fields.forEach(fieldId => {
                    const field = document.getElementById(fieldId);
                    if (field && !validateField(fieldId, field.value)) {
                        isValid = false;
                    }
                });
                
                if (isValid) {
                    const submitBtn = document.getElementById('submitBtn');
                    submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Creating Account...';
                    submitBtn.disabled = true;
                    
                    // Submit the form
                    setTimeout(() => {
                        this.submit();
                    }, 1000);
                }
            });
        });
    </script>
</body>
</html>