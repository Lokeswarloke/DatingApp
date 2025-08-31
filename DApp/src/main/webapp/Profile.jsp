<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile - Dating App</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <link rel="stylesheet" href="/DApp/styles/profile.css">
</head>
<body>
    <!-- Navigation Bar -->
    <nav class="navbar">
        <div class="nav-left">
            <button class="profile-btn active" onclick="location.reload()" title="View Profile">
                <i class="fas fa-user-circle"></i>
                Profile
            </button>

        </div>

        <div class="nav-buttons">
            <form action="Home" method="get">
    <button class="nav-btn" title="Home">
        <i class="fas fa-home"></i>
        Home
    </button>
</form>

            <button class="nav-btn logout-btn" onclick="location.href='index.jsp'" title="Sign Out">
                <i class="fas fa-sign-out-alt"></i>
                Logout
            </button>
        </div>
    </nav>

    <!-- Profile Content -->
    <div class="profile-container">
        <!-- Left Half - Profile Photo -->
        <div class="profile-left">
            <div class="username-display" id="usernameDisplay">@<%= session.getAttribute("username") %></div>
            
            <div class="profile-photo-container">
                <div class="photo-placeholder" id="photoContainer">
                    <i class="fas fa-user"></i>
                </div>
                <input type="file" id="photoUpload" class="upload-input" accept="image/*" onchange="handlePhotoUpload(event)">
            </div>

            <!-- Separate Image Upload Form -->
            <form id="imageForm" action="ImageUpload" method="post" enctype="multipart/form-data" style="margin-top: 20px;">
                <input type="hidden" name="imageBase64" id="imageBase64">
                <button type="button" class="photo-upload-btn" onclick="document.getElementById('photoUpload').click()">
                    <i class="fas fa-camera"></i>
                    Choose Photo
                </button>
                <button type="submit" class="save-image-btn" id="saveImageBtn" style="display: none;">
                    <i class="fas fa-upload"></i>
                    Upload Photo
                </button>
            </form>

            <p style="color: var(--text-secondary); font-size: 14px; line-height: 1.6; font-weight: 400; margin-top: 15px;">
                Click "Choose Photo" to select your profile picture, then click "Upload Photo" to save it! 💜
            </p>

            <!-- Image Upload Messages -->
            <div class="image-success-message" id="imageSuccessMessage">
                ✨ Profile photo uploaded successfully! 📸
            </div>
            
            <div class="image-error-message" id="imageErrorMessage">
                ❌ Failed to upload photo. Please try again.
            </div>
        </div>

        <!-- Right Half - Profile Details -->
        <div class="profile-right">
            <h2>Update Your Profile Details</h2>
            
            <!-- Success Message -->
            <div class="success-message" id="successMessage">
                ✨ Profile details updated successfully! Looking amazing! 🎉
            </div>
            
            <!-- Error Message -->
            <div class="error-message" id="errorMessage">
                ❌ Failed to update profile details. Please try again.
            </div>
            
            <!-- Profile Details Form (Separate from Image) -->
            <form id="profileForm" action="Profile" method="post" onsubmit="return validateAndSubmit(event)">
                
                <div class="form-group">
                    <label for="bio">Bio</label>
                    <textarea name="bio" id="bio" placeholder="Tell us about yourself... What makes you unique?" required></textarea>
                </div>

                <div class="form-group">
                    <label for="hobbies">Hobbies & Interests</label>
                    <input type="text" name="hobbies" id="hobbies" placeholder="e.g., Reading, Hiking, Photography, Cooking" required>
                </div>

                <div class="form-group">
                    <label for="job">Job/Profession</label>
                    <input type="text" name="job" id="job" placeholder="e.g., Software Engineer, Teacher, Artist" required>
                </div>

                <div class="form-group">
                    <label for="location">Location</label>
                    <input type="text" name="location" id="location" placeholder="e.g., New York, NY" required>
                </div>

                <button type="submit" class="save-btn">
                    <i class="fas fa-save"></i> Update Profile Details
                </button>
            </form>
        </div>
    </div>

    <!-- Floating Hearts Background -->
    <div class="floating-hearts" id="floatingHearts"></div>

    <script>
        // Profile data storage
        let profileData = {
            username: '<%= session.getAttribute("username") %>',
            bio: '',
            hobbies: '',
            job: '',
            location: '',
            profilePhoto: null
        };

        // Handle photo upload
        function handlePhotoUpload(event) {
            const file = event.target.files[0];
            if (file) {
                console.log('File selected:', file.name, 'Size:', file.size, 'bytes');
                const reader = new FileReader();
                reader.onload = function(e) {
                    const photoContainer = document.getElementById('photoContainer');
                    photoContainer.innerHTML = `<img src="${e.target.result}" alt="Profile Photo" class="profile-photo">`;
                    
                    // Store Base64 data in hidden field
                    document.getElementById('imageBase64').value = e.target.result;
                    profileData.profilePhoto = e.target.result;
                    
                    // Show upload button
                    document.getElementById('saveImageBtn').style.display = 'inline-block';
                    
                    console.log('Image processed and ready for upload');
                };
                reader.readAsDataURL(file);
            }
        }

        // Validate and submit profile details form
        function validateAndSubmit(event) {
            // Get form data
            const bio = document.getElementById('bio').value.trim();
            const hobbies = document.getElementById('hobbies').value.trim();
            const job = document.getElementById('job').value.trim();
            const location = document.getElementById('location').value.trim();
            
            console.log('=== FORM VALIDATION ===');
            console.log('Bio:', bio);
            console.log('Hobbies:', hobbies);
            console.log('Job:', job);
            console.log('Location:', location);
            console.log('========================');
            
            // Basic validation
            if (!bio || !hobbies || !job || !location) {
                alert('Please fill in all required fields!');
                return false;
            }
            
            // Show loading state
            const submitBtn = document.querySelector('.save-btn');
            submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Updating...';
            submitBtn.disabled = true;
            
            // Save to localStorage for persistence
            localStorage.setItem('profileData', JSON.stringify({
                bio: bio,
                hobbies: hobbies,
                job: job,
                location: location
            }));
            
            return true; // Allow form submission
        }

        // Handle image form submission
        document.getElementById('imageForm').addEventListener('submit', function(e) {
            e.preventDefault();
            
            const imageData = document.getElementById('imageBase64').value;
            if (!imageData) {
                alert('Please select an image first!');
                return;
            }
            
            const saveImageBtn = document.getElementById('saveImageBtn');
            saveImageBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Uploading...';
            saveImageBtn.disabled = true;
            
            // Here you would normally submit to your image upload servlet
            // For now, we'll simulate success
            setTimeout(() => {
                const imageSuccessMessage = document.getElementById('imageSuccessMessage');
                imageSuccessMessage.classList.add('show');
                setTimeout(() => {
                    imageSuccessMessage.classList.remove('show');
                }, 3000);
                
                saveImageBtn.innerHTML = '<i class="fas fa-upload"></i> Upload Photo';
                saveImageBtn.disabled = false;
                saveImageBtn.style.display = 'none';
            }, 1000);
        });

        // Load saved profile data on page load
        function loadProfile() {
            const saved = JSON.parse(localStorage.getItem('profileData') || '{}');
            profileData = { ...profileData, ...saved };
            
            if (profileData.bio) document.getElementById('bio').value = profileData.bio;
            if (profileData.hobbies) document.getElementById('hobbies').value = profileData.hobbies;
            if (profileData.job) document.getElementById('job').value = profileData.job;
            if (profileData.location) document.getElementById('location').value = profileData.location;
            
            if (profileData.profilePhoto) {
                const photoContainer = document.getElementById('photoContainer');
                photoContainer.innerHTML = `<img src="${profileData.profilePhoto}" alt="Profile Photo" class="profile-photo">`;
                document.getElementById('imageBase64').value = profileData.profilePhoto;
            }
        }

        // Page load handling
        document.addEventListener('DOMContentLoaded', function() {
            loadProfile();
            createFloatingHearts();
            
            // Check URL parameters for success/error messages
            const urlParams = new URLSearchParams(window.location.search);
            
            if (urlParams.get('success') === 'true') {
                const successMessage = document.getElementById('successMessage');
                successMessage.classList.add('show');
                setTimeout(() => {
                    successMessage.classList.remove('show');
                }, 5000);
                
                // Clean URL
                window.history.replaceState({}, document.title, window.location.pathname);
            }
            
            if (urlParams.get('error') === 'true') {
                const errorMessage = document.getElementById('errorMessage');
                errorMessage.classList.add('show');
                setTimeout(() => {
                    errorMessage.classList.remove('show');
                }, 5000);
                
                // Clean URL
                window.history.replaceState({}, document.title, window.location.pathname);
            }
            
            // Check for image upload success/error
            if (urlParams.get('imageSuccess') === 'true') {
                const imageSuccessMessage = document.getElementById('imageSuccessMessage');
                imageSuccessMessage.classList.add('show');
                setTimeout(() => {
                    imageSuccessMessage.classList.remove('show');
                }, 5000);
            }
            
            if (urlParams.get('imageError') === 'true') {
                const imageErrorMessage = document.getElementById('imageErrorMessage');
                imageErrorMessage.classList.add('show');
                setTimeout(() => {
                    imageErrorMessage.classList.remove('show');
                }, 5000);
            }
            
            // Add hover effects to form inputs
            const inputs = document.querySelectorAll('input, textarea');
            inputs.forEach(input => {
                input.addEventListener('focus', function() {
                    this.style.transform = 'translateY(-2px)';
                });
                
                input.addEventListener('blur', function() {
                    this.style.transform = 'translateY(0)';
                });
            });

            animatePlaceholders();
        });

        // Create floating hearts background
        function createFloatingHearts() {
            const heartsContainer = document.getElementById('floatingHearts');
            const heartSymbols = ['♥', '💜', '💖', '💕', '💗'];
            
            function addHeart() {
                const heart = document.createElement('div');
                heart.className = 'heart';
                heart.innerHTML = heartSymbols[Math.floor(Math.random() * heartSymbols.length)];
                heart.style.left = Math.random() * 100 + '%';
                heart.style.animationDuration = (Math.random() * 8 + 8) + 's';
                heart.style.animationDelay = Math.random() * 2 + 's';
                heartsContainer.appendChild(heart);
                
                setTimeout(() => {
                    heart.remove();
                }, 12000);
            }
            
            setInterval(addHeart, 2000);
            
            for (let i = 0; i < 5; i++) {
                setTimeout(addHeart, i * 1000);
            }
        }

        function animatePlaceholders() {
            const placeholders = [
                { element: document.getElementById('bio'), texts: [
                    'Tell us about yourself... What makes you unique?',
                    'Share your story, dreams, and what makes you smile...',
                    'What adventures are you looking for?'
                ]},
                { element: document.getElementById('hobbies'), texts: [
                    'e.g., Reading, Hiking, Photography, Cooking',
                    'e.g., Dancing, Gaming, Traveling, Art',
                    'e.g., Music, Sports, Movies, Yoga'
                ]},
                { element: document.getElementById('job'), texts: [
                    'e.g., Software Engineer, Teacher, Artist',
                    'e.g., Doctor, Designer, Entrepreneur',
                    'e.g., Writer, Chef, Photographer'
                ]},
                { element: document.getElementById('location'), texts: [
                    'e.g., New York, NY',
                    'e.g., Los Angeles, CA',
                    'e.g., Chicago, IL'
                ]}
            ];

            placeholders.forEach(({ element, texts }, index) => {
                let currentTextIndex = 0;
                setInterval(() => {
                    if (element && !element.value && document.activeElement !== element) {
                        element.placeholder = texts[currentTextIndex];
                        currentTextIndex = (currentTextIndex + 1) % texts.length;
                    }
                }, 4000 + index * 1000);
            });
        }

        document.querySelector('.search-bar').addEventListener('keypress', function(e) {
            if (e.key === 'Enter') {
                const searchTerm = this.value;
                console.log('Searching for:', searchTerm);
                alert(`Searching for: ${searchTerm}`);
            }
        });
    </script>

    <style>
        /* Additional styles for the new buttons */
        .save-image-btn {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            padding: 12px 20px;
            border-radius: 25px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-left: 10px;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
        }

        .save-image-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(102, 126, 234, 0.6);
        }

        .save-image-btn:disabled {
            opacity: 0.6;
            cursor: not-allowed;
            transform: none;
        }

        .image-success-message, .image-error-message {
            padding: 15px;
            border-radius: 10px;
            margin: 15px 0;
            font-weight: 500;
            text-align: center;
            opacity: 0;
            transform: translateY(-20px);
            transition: all 0.3s ease;
        }

        .image-success-message {
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            color: white;
            border: 2px solid #4facfe;
        }

        .image-error-message {
            background: linear-gradient(135deg, #ff6b6b 0%, #ee5a52 100%);
            color: white;
            border: 2px solid #ff6b6b;
        }

        .image-success-message.show, .image-error-message.show {
            opacity: 1;
            transform: translateY(0);
        }

        .photo-upload-btn {
            background: linear-gradient(135deg, #ff9a9e 0%, #fecfef 100%);
            color: #333;
            border: none;
            padding: 12px 20px;
            border-radius: 25px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(255, 154, 158, 0.4);
        }

        .photo-upload-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(255, 154, 158, 0.6);
        }
    </style>
</body>
</html>