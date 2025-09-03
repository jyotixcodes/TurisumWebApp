<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Tripzy - Reset Password</title>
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
        --gradient-warning: linear-gradient(135deg, #ff9a9e 0%, #fecfef 100%);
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
    .password-hero {
        position: relative;
        min-height: 100vh;
        background: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)), 
                    url('https://thumbs.dreamstime.com/b/collage-india-images-travel-background-my-photos-81218520.jpg') no-repeat center center/cover;
        display: flex;
        justify-content: center;
        align-items: center;
        overflow: hidden;
        padding: 20px 0;
    }

    .password-hero::before {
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

    /* Password Container - Reduced size */
    .password-container {
        position: relative;
        z-index: 2;
        max-width: 420px;
        width: 90%;
        padding: 0;
        animation: slideInUp 0.8s ease-out;
    }

    .password-card {
        background: rgba(255, 255, 255, 0.95);
        backdrop-filter: blur(20px);
        border: 1px solid rgba(255, 255, 255, 0.2);
        border-radius: 20px;
        padding: 30px 35px;
        box-shadow: 0 25px 60px rgba(0, 0, 0, 0.3);
        text-align: center;
        position: relative;
        overflow: hidden;
    }

    .password-card::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255,255,255,0.4), transparent);
        transition: left 0.5s;
    }

    .password-card:hover::before {
        left: 100%;
    }

    /* Icon - Smaller */
    .password-icon {
        width: 60px;
        height: 60px;
        margin: 0 auto 20px;
        background: var(--gradient-warning);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.8rem;
        color: white;
        box-shadow: 0 10px 25px rgba(255, 154, 158, 0.3);
        position: relative;
        z-index: 2;
    }

    /* Title - Smaller */
    .password-title {
        font-size: 1.8rem;
        font-weight: 700;
        margin-bottom: 8px;
        background: var(--gradient-warning);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
        position: relative;
        z-index: 2;
    }

    .password-subtitle {
        color: #666;
        margin-bottom: 25px;
        font-size: 0.9rem;
        font-weight: 400;
        position: relative;
        z-index: 2;
    }

    /* Form Styling - Compact */
    .form-group {
        margin-bottom: 18px;
        text-align: left;
        position: relative;
        z-index: 2;
    }

    .form-label {
        font-weight: 600;
        color: var(--dark-color);
        margin-bottom: 6px;
        font-size: 0.9rem;
        display: flex;
        align-items: center;
        gap: 6px;
    }

    .form-control {
        border: 2px solid #e9ecef;
        border-radius: 12px;
        padding: 12px 16px;
        font-size: 0.95rem;
        transition: all 0.3s ease;
        background: rgba(255, 255, 255, 0.9);
        position: relative;
    }

    .form-control:focus {
        border-color: var(--accent-color);
        box-shadow: 0 0 0 0.2rem rgba(69, 183, 209, 0.25);
        background: white;
        transform: translateY(-1px);
    }

    .form-control::placeholder {
        color: #adb5bd;
        font-weight: 300;
        font-size: 0.85rem;
    }

    /* Password Strength Indicator - Compact */
    .password-strength {
        margin-top: 8px;
        height: 3px;
        border-radius: 2px;
        background: #e9ecef;
        overflow: hidden;
        display: none;
    }

    .strength-bar {
        height: 100%;
        width: 0%;
        transition: all 0.3s ease;
        border-radius: 2px;
    }

    .strength-weak { background: #dc3545; }
    .strength-medium { background: #ffc107; }
    .strength-strong { background: #28a745; }

    .strength-text {
        font-size: 0.75rem;
        margin-top: 4px;
        font-weight: 500;
    }

    /* Update Button - Compact */
    .update-btn {
        width: 100%;
        padding: 12px;
        font-size: 1rem;
        font-weight: 600;
        border: none;
        border-radius: 12px;
        background: var(--gradient-warning);
        color: white;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        transition: all 0.4s ease;
        margin: 20px 0 15px 0;
        position: relative;
        overflow: hidden;
        z-index: 2;
    }

    .update-btn::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
        transition: left 0.5s;
    }

    .update-btn:hover::before {
        left: 100%;
    }

    .update-btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 10px 25px rgba(255, 154, 158, 0.4);
        background: var(--gradient-accent);
    }

    .update-btn:active {
        transform: translateY(-1px);
    }

    /* Links - Compact */
    .password-links {
        margin-top: 20px;
        position: relative;
        z-index: 2;
    }

    .password-links a {
        color: var(--accent-color);
        text-decoration: none;
        font-weight: 500;
        font-size: 0.9rem;
        transition: all 0.3s ease;
        position: relative;
    }

    .password-links a::after {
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

    .password-links a:hover {
        color: var(--primary-color);
        transform: translateY(-1px);
    }

    .password-links a:hover::after {
        width: 100%;
    }

    .back-login-link {
        margin-top: 12px;
        padding-top: 15px;
        border-top: 1px solid #e9ecef;
    }

    /* Back Link */
    .back-link {
        position: absolute;
        top: 20px;
        left: 20px;
        z-index: 3;
        padding: 10px 20px;
        background: rgba(255, 255, 255, 0.1);
        color: white;
        text-decoration: none;
        border-radius: 20px;
        font-weight: 500;
        font-size: 0.9rem;
        transition: all 0.3s ease;
        backdrop-filter: blur(10px);
        border: 1px solid rgba(255, 255, 255, 0.2);
    }

    .back-link:hover {
        background: rgba(255, 255, 255, 0.2);
        color: white;
        transform: translateY(-1px);
        box-shadow: 0 8px 20px rgba(0, 0, 0, 0.2);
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
        color: rgba(255, 255, 255, 0.08);
        animation: float 6s ease-in-out infinite;
    }

    .floating-icon:nth-child(1) {
        top: 15%;
        left: 8%;
        animation-delay: 0s;
        font-size: 2rem;
    }

    .floating-icon:nth-child(2) {
        top: 70%;
        right: 10%;
        animation-delay: 2s;
        font-size: 1.8rem;
    }

    .floating-icon:nth-child(3) {
        bottom: 15%;
        left: 15%;
        animation-delay: 4s;
        font-size: 2.2rem;
    }

    .floating-icon:nth-child(4) {
        top: 25%;
        right: 20%;
        animation-delay: 1s;
        font-size: 1.9rem;
    }

    /* Security Tips - Compact */
    .security-tips {
        background: rgba(69, 183, 209, 0.08);
        border-left: 3px solid var(--accent-color);
        padding: 12px;
        margin: 15px 0;
        border-radius: 6px;
        text-align: left;
        font-size: 0.8rem;
        color: #666;
        position: relative;
        z-index: 2;
    }

    .security-tips h6 {
        color: var(--accent-color);
        margin-bottom: 8px;
        font-weight: 600;
        font-size: 0.85rem;
    }

    .security-tips ul {
        margin: 0;
        padding-left: 16px;
    }

    .security-tips li {
        margin-bottom: 3px;
        line-height: 1.3;
    }

    /* Animations */
    @keyframes slideInUp {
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
        0%, 100% {
            transform: translateY(0px);
        }
        50% {
            transform: translateY(-15px);
        }
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        .password-container {
            max-width: 95%;
        }
        
        .password-card {
            padding: 25px 20px;
        }
        
        .password-title {
            font-size: 1.6rem;
        }
        
        .back-link {
            top: 15px;
            left: 15px;
            padding: 8px 16px;
            font-size: 0.85rem;
        }
        
        .floating-icon {
            display: none;
        }

        .password-hero {
            padding: 15px 0;
        }
    }

    @media (max-width: 480px) {
        .password-card {
            padding: 20px 18px;
        }
        
        .password-title {
            font-size: 1.5rem;
        }
        
        .form-control {
            padding: 10px 14px;
        }

        .password-hero {
            padding: 10px 0;
        }
    }

    /* Loading Spinner */
    .loading-spinner {
        display: none;
        width: 18px;
        height: 18px;
        border: 2px solid rgba(255, 255, 255, 0.3);
        border-left: 2px solid white;
        border-radius: 50%;
        animation: spin 1s linear infinite;
        margin-left: 8px;
    }

    @keyframes spin {
        0% { transform: rotate(0deg); }
        100% { transform: rotate(360deg); }
    }

    /* Input Icons */
    .input-icon {
        color: var(--accent-color);
        font-size: 0.85rem;
    }
</style>
</head>
<body>

<!-- Back to Login -->
<a href="Login.jsp" class="back-link">
    <i class="fas fa-arrow-left me-2"></i>Back to Login
</a>

<!-- Password Hero Section -->
<div class="password-hero">
    <!-- Floating Elements -->
    <div class="floating-elements">
        <div class="floating-icon"><i class="fas fa-shield-alt"></i></div>
        <div class="floating-icon"><i class="fas fa-key"></i></div>
        <div class="floating-icon"><i class="fas fa-lock"></i></div>
        <div class="floating-icon"><i class="fas fa-user-shield"></i></div>
    </div>

    <div class="password-container">
        <div class="password-card">
            <div class="password-icon">
                <i class="fas fa-key"></i>
            </div>
            
            <h2 class="password-title">Reset Password</h2>
            <p class="password-subtitle">Enter your username and new password below</p>

            <form action="PasswordUpdateServe" method="post" onsubmit="handlePasswordUpdate()">
                <div class="form-group">
                    <label for="uname" class="form-label">
                        <i class="fas fa-user input-icon"></i>Username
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
                        <i class="fas fa-lock input-icon"></i>New Password
                    </label>
                    <input 
                        type="password" 
                        class="form-control" 
                        name="pass" 
                        id="pass"
                        placeholder="Enter your new password"
                        required
                    />
                    <div class="password-strength" id="passwordStrength">
                        <div class="strength-bar" id="strengthBar"></div>
                    </div>
                    <div class="strength-text" id="strengthText"></div>
                </div>

                <!-- Security Tips - Compact -->
                <div class="security-tips">
                    <h6><i class="fas fa-info-circle me-1"></i>Security Tips</h6>
                    <ul>
                        <li>Use 8+ characters with uppercase, lowercase, numbers</li>
                        <li>Avoid personal information and common words</li>
                    </ul>
                </div>
                
                <button type="submit" class="update-btn">
                    <i class="fas fa-sync-alt me-2"></i>
                    Update Password
                    <div class="loading-spinner"></div>
                </button>
            </form>

            <div class="password-links">
                <div class="back-login-link text-center">
                    <span style="color: #666; font-size: 0.9rem;">Remember your password? </span>
                    <a href="Login.jsp">
                        <i class="fas fa-sign-in-alt me-1"></i>Back to Login
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
// Password strength checker
function checkPasswordStrength(password) {
    const strengthBar = document.getElementById('strengthBar');
    const strengthText = document.getElementById('strengthText');
    const strengthContainer = document.getElementById('passwordStrength');
    
    if (password.length === 0) {
        strengthContainer.style.display = 'none';
        strengthText.textContent = '';
        return;
    }
    
    strengthContainer.style.display = 'block';
    
    let strength = 0;
    let feedback = [];
    
    // Length check
    if (password.length >= 8) strength += 25;
    else feedback.push('8+ chars');
    
    // Uppercase check
    if (/[A-Z]/.test(password)) strength += 25;
    else feedback.push('uppercase');
    
    // Lowercase check
    if (/[a-z]/.test(password)) strength += 25;
    else feedback.push('lowercase');
    
    // Number or special character check
    if (/[\d\W]/.test(password)) strength += 25;
    else feedback.push('number/symbol');
    
    // Update strength bar
    strengthBar.style.width = strength + '%';
    
    // Update colors and text
    if (strength < 50) {
        strengthBar.className = 'strength-bar strength-weak';
        strengthText.textContent = 'Weak - Need: ' + feedback.join(', ');
        strengthText.style.color = '#dc3545';
    } else if (strength < 100) {
        strengthBar.className = 'strength-bar strength-medium';
        strengthText.textContent = 'Medium - Add: ' + feedback.join(', ');
        strengthText.style.color = '#ffc107';
    } else {
        strengthBar.className = 'strength-bar strength-strong';
        strengthText.textContent = 'Strong password!';
        strengthText.style.color = '#28a745';
    }
}

// Add event listeners
document.addEventListener('DOMContentLoaded', function() {
    const passwordInput = document.getElementById('pass');
    const inputs = document.querySelectorAll('.form-control');
    
    // Password strength checking
    passwordInput.addEventListener('input', function() {
        checkPasswordStrength(this.value);
    });
    
    // Add focus effects to form inputs
    inputs.forEach(input => {
        input.addEventListener('focus', function() {
            this.parentElement.style.transform = 'translateY(-1px)';
        });
        
        input.addEventListener('blur', function() {
            this.parentElement.style.transform = 'translateY(0)';
        });
    });

    // Add ripple effect to update button
    const updateBtn = document.querySelector('.update-btn');
    updateBtn.addEventListener('click', function(e) {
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

// Handle form submission
function handlePasswordUpdate() {
    const button = document.querySelector('.update-btn');
    const spinner = document.querySelector('.loading-spinner');
    button.disabled = true;
    spinner.style.display = 'inline-block';
    button.innerHTML = '<i class="fas fa-sync-alt me-2"></i>Updating... <div class="loading-spinner"></div>';
}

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
