<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Tripzy - Login</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<style>
    :root {
        --primary-color: #ff6b6b;
        --secondary-color: #4ecdc4;
        --accent-color: #45b7d1;
        --dark-color: #2c3e50;
        --light-color: #f8f9fa;
        --gradient-primary: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        --gradient-secondary: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
        --gradient-accent: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
        --gradient-success: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
    }

    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Poppins', sans-serif;
        line-height: 1.6;
        overflow-x: hidden;
    }

    /* Background Section */
    .login-hero {
        position: relative;
        min-height: 100vh;
        background: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)), 
                    url('https://thumbs.dreamstime.com/b/collage-india-images-travel-background-my-photos-81218520.jpg') no-repeat center center/cover;
        display: flex;
        justify-content: center;
        align-items: center;
        overflow: hidden;
    }

    .login-hero::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: var(--gradient-primary);
        opacity: 0.3;
        z-index: 1;
    }

    /* Login Container */
    .login-container {
        position: relative;
        z-index: 2;
        max-width: 450px;
        width: 90%;
        padding: 0;
        animation: slideInUp 0.8s ease-out;
    }

    .login-card {
        background: rgba(255, 255, 255, 0.95);
        backdrop-filter: blur(20px);
        border: 1px solid rgba(255, 255, 255, 0.2);
        border-radius: 25px;
        padding: 50px 40px;
        box-shadow: 0 25px 60px rgba(0, 0, 0, 0.3);
        text-align: center;
        position: relative;
        overflow: hidden;
    }

    .login-card::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255,255,255,0.4), transparent);
        transition: left 0.5s;
    }

    .login-card:hover::before {
        left: 100%;
    }

    /* Title */
    .login-title {
        font-size: 2.2rem;
        font-weight: 700;
        margin-bottom: 10px;
        background: var(--gradient-secondary);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
        position: relative;
        z-index: 2;
    }

    .login-subtitle {
        color: #666;
        margin-bottom: 40px;
        font-size: 1rem;
        font-weight: 400;
        position: relative;
        z-index: 2;
    }

    /* Form Styling */
    .form-group {
        margin-bottom: 25px;
        text-align: left;
        position: relative;
        z-index: 2;
    }

    .form-label {
        font-weight: 600;
        color: var(--dark-color);
        margin-bottom: 8px;
        font-size: 0.95rem;
    }

    .form-control {
        border: 2px solid #e9ecef;
        border-radius: 15px;
        padding: 15px 20px;
        font-size: 1rem;
        transition: all 0.3s ease;
        background: rgba(255, 255, 255, 0.9);
        position: relative;
    }

    .form-control:focus {
        border-color: var(--accent-color);
        box-shadow: 0 0 0 0.2rem rgba(69, 183, 209, 0.25);
        background: white;
        transform: translateY(-2px);
    }

    .form-control::placeholder {
        color: #adb5bd;
        font-weight: 300;
    }

    /* Login Button */
    .login-btn {
        width: 100%;
        padding: 15px;
        font-size: 1.1rem;
        font-weight: 600;
        border: none;
        border-radius: 15px;
        background: var(--gradient-accent);
        color: white;
        text-transform: uppercase;
        letter-spacing: 1px;
        transition: all 0.4s ease;
        margin: 30px 0 20px 0;
        position: relative;
        overflow: hidden;
        z-index: 2;
    }

    .login-btn::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
        transition: left 0.5s;
    }

    .login-btn:hover::before {
        left: 100%;
    }

    .login-btn:hover {
        transform: translateY(-3px);
        box-shadow: 0 15px 35px rgba(69, 183, 209, 0.4);
        background: var(--gradient-secondary);
    }

    .login-btn:active {
        transform: translateY(-1px);
    }

    /* Links */
    .login-links {
        margin-top: 25px;
        position: relative;
        z-index: 2;
    }

    .login-links a {
        color: var(--accent-color);
        text-decoration: none;
        font-weight: 500;
        transition: all 0.3s ease;
        position: relative;
    }

    .login-links a::after {
        content: '';
        position: absolute;
        width: 0;
        height: 2px;
        bottom: -2px;
        left: 50%;
        background: var(--gradient-accent);
        transition: all 0.3s ease;
        transform: translateX(-50%);
    }

    .login-links a:hover {
        color: var(--primary-color);
        transform: translateY(-2px);
    }

    .login-links a:hover::after {
        width: 100%;
    }

    .signup-link {
        margin-top: 15px;
        padding-top: 20px;
        border-top: 1px solid #e9ecef;
    }

    /* Back Link */
    .back-link {
        position: absolute;
        top: 30px;
        left: 30px;
        z-index: 3;
        padding: 12px 25px;
        background: rgba(255, 255, 255, 0.1);
        color: white;
        text-decoration: none;
        border-radius: 25px;
        font-weight: 500;
        transition: all 0.3s ease;
        backdrop-filter: blur(10px);
        border: 1px solid rgba(255, 255, 255, 0.2);
    }

    .back-link:hover {
        background: rgba(255, 255, 255, 0.2);
        color: white;
        transform: translateY(-2px);
        box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
    }

    /* Floating Elements */
    .floating-elements {
        position: absolute;
        width: 100%;
        height: 100%;
        overflow: hidden;
        z-index: 1;
    }

    .floating-icon {
        position: absolute;
        color: rgba(255, 255, 255, 0.1);
        animation: float 6s ease-in-out infinite;
    }

    .floating-icon:nth-child(1) {
        top: 15%;
        left: 8%;
        animation-delay: 0s;
        font-size: 2.5rem;
    }

    .floating-icon:nth-child(2) {
        top: 70%;
        right: 10%;
        animation-delay: 2s;
        font-size: 2rem;
    }

    .floating-icon:nth-child(3) {
        bottom: 15%;
        left: 15%;
        animation-delay: 4s;
        font-size: 2.8rem;
    }

    .floating-icon:nth-child(4) {
        top: 25%;
        right: 20%;
        animation-delay: 1s;
        font-size: 2.2rem;
    }

    /* Animations */
    @keyframes slideInUp {
        from {
            opacity: 0;
            transform: translateY(50px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    @keyframes float {
        0%, 100% {
            transform: translateY(0px);
        }
        50% {
            transform: translateY(-20px);
        }
    }

    /* Success/Error Alerts */
    .alert-custom {
        position: fixed;
        top: 20px;
        right: 20px;
        z-index: 9999;
        padding: 15px 25px;
        border-radius: 15px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        animation: slideInRight 0.5s ease-out;
    }

    .alert-success {
        background: var(--gradient-success);
        color: white;
        border: none;
    }

    .alert-info {
        background: var(--gradient-accent);
        color: white;
        border: none;
    }

    @keyframes slideInRight {
        from {
            opacity: 0;
            transform: translateX(100%);
        }
        to {
            opacity: 1;
            transform: translateX(0);
        }
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        .login-container {
            max-width: 95%;
        }
        
        .login-card {
            padding: 40px 30px;
        }
        
        .login-title {
            font-size: 1.8rem;
        }
        
        .back-link {
            top: 20px;
            left: 20px;
            padding: 10px 20px;
            font-size: 0.9rem;
        }
        
        .floating-icon {
            display: none;
        }
    }

    @media (max-width: 480px) {
        .login-card {
            padding: 30px 25px;
        }
        
        .login-title {
            font-size: 1.6rem;
        }
        
        .form-control {
            padding: 12px 15px;
        }
    }

    /* Loading Spinner */
    .loading-spinner {
        display: none;
        width: 20px;
        height: 20px;
        border: 2px solid rgba(255, 255, 255, 0.3);
        border-left: 2px solid white;
        border-radius: 50%;
        animation: spin 1s linear infinite;
        margin-left: 10px;
    }

    @keyframes spin {
        0% { transform: rotate(0deg); }
        100% { transform: rotate(360deg); }
    }
</style>

<script>
    // Show alert if URL has success parameter
    window.onload = function() {
        const urlParams = new URLSearchParams(window.location.search);
        if (urlParams.get('success') === '1') {
            showAlert("Registration completed successfully! Welcome to Tripzy!", 'success');
        }
        if (urlParams.get('success') === '2') {
            showAlert("Password changed successfully!", 'info');
        }
    }

    function showAlert(message, type) {
        const alertDiv = document.createElement('div');
        alertDiv.className = `alert-custom alert-${type}`;
        alertDiv.innerHTML = `
            <i class="fas fa-check-circle me-2"></i>
            ${message}
        `;
        document.body.appendChild(alertDiv);
        
        setTimeout(() => {
            alertDiv.remove();
        }, 5000);
    }

    // Add loading state to login button
    function handleLogin() {
        const button = document.querySelector('.login-btn');
        const spinner = document.querySelector('.loading-spinner');
        button.disabled = true;
        spinner.style.display = 'inline-block';
        button.innerHTML = 'Logging in... <div class="loading-spinner"></div>';
    }
</script>
</head>
<body>

<!-- Back to Index -->
<a href="op.jsp" class="back-link">
    <i class="fas fa-arrow-left me-2"></i>Back to Home
</a>

<!-- Login Hero Section -->
<div class="login-hero">
    <!-- Floating Elements -->
    <div class="floating-elements">
        <div class="floating-icon"><i class="fas fa-plane"></i></div>
        <div class="floating-icon"><i class="fas fa-passport"></i></div>
        <div class="floating-icon"><i class="fas fa-suitcase"></i></div>
        <div class="floating-icon"><i class="fas fa-map-signs"></i></div>
    </div>

    <div class="login-container">
        <div class="login-card">
            <h2 class="login-title">Welcome Back</h2>
            <p class="login-subtitle">Sign in to continue your journey with Tripzy</p>

            <form action="LoginServe" method="post" onsubmit="handleLogin()">
                <div class="form-group">
                    <label for="uname" class="form-label">
                        <i class="fas fa-user me-2"></i>Username
                    </label>
                    <input 
                        type="text" 
                        class="form-control" 
                        name="uname" 
                        id="uname"
                        placeholder="Enter your username"
                        required
                    />
                </div>
                
                <div class="form-group">
                    <label for="pass" class="form-label">
                        <i class="fas fa-lock me-2"></i>Password
                    </label>
                    <input 
                        type="password" 
                        class="form-control" 
                        name="pass" 
                        id="pass"
                        placeholder="Enter your password"
                        required
                    />
                </div>
                
                <button type="submit" class="login-btn">
                    <i class="fas fa-sign-in-alt me-2"></i>
                    Login to Tripzy
                    <div class="loading-spinner"></div>
                </button>
            </form>

            <div class="login-links">
                <div class="text-center">
                    <a href="PasswordUpdate.jsp">
                        <i class="fas fa-key me-1"></i>Forgot Password?
                    </a>
                </div>
                
                <div class="signup-link text-center">
                    <span style="color: #666;">Don't have an account? </span>
                    <a href="Register.jsp">
                        <i class="fas fa-user-plus me-1"></i>Create Account
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
// Add focus effects to form inputs
document.addEventListener('DOMContentLoaded', function() {
    const inputs = document.querySelectorAll('.form-control');
    
    inputs.forEach(input => {
        input.addEventListener('focus', function() {
            this.parentElement.style.transform = 'translateY(-2px)';
        });
        
        input.addEventListener('blur', function() {
            this.parentElement.style.transform = 'translateY(0)';
        });
    });

    // Add ripple effect to login button
    const loginBtn = document.querySelector('.login-btn');
    loginBtn.addEventListener('click', function(e) {
        const ripple = document.createElement('span');
        const rect = this.getBoundingClientRect();
        const size = Math.max(rect.width, rect.height);
        const x = e.clientX - rect.left - size / 2;
        const y = e.clientY - rect.top - size / 2;
        
        ripple.style.cssText = `
            position: absolute;
            width: ${size}px;
            height: ${size}px;
            left: ${x}px;
            top: ${y}px;
            background: rgba(255,255,255,0.3);
            border-radius: 50%;
            transform: scale(0);
            animation: ripple 0.6s linear;
            pointer-events: none;
        `;
        
        this.appendChild(ripple);
        
        setTimeout(() => {
            ripple.remove();
        }, 600);
    });
});

// Add CSS for ripple animation
const style = document.createElement('style');
style.textContent = `
    @keyframes ripple {
        to {
            transform: scale(2);
            opacity: 0;
        }
    }
`;
document.head.appendChild(style);
</script>

</body>
</html>
