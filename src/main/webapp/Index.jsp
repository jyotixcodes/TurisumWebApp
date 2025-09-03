<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Tripzy - Welcome</title>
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
        --gradient-welcome: linear-gradient(135deg, #ff9a9e 0%, #fecfef 50%, #fecfef 100%);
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

    /* Welcome Hero Section */
    .welcome-hero {
        position: relative;
        height: 100vh;
        background: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)), 
                    url('https://images.unsplash.com/photo-1507525428034-b723cf961d3e') no-repeat center center/cover;
        display: flex;
        justify-content: center;
        align-items: center;
        flex-direction: column;
        color: white;
        text-align: center;
        overflow: hidden;
    }

    .welcome-hero::before {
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

    .welcome-content {
        z-index: 2;
        animation: fadeInUp 1.2s ease-out;
        max-width: 800px;
        padding: 0 20px;
    }

    .welcome-title {
        font-size: 3.5rem;
        font-weight: 700;
        margin-bottom: 20px;
        text-shadow: 2px 2px 4px rgba(0,0,0,0.5);
        background: var(--gradient-welcome);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
    }

    .welcome-subtitle {
        font-size: 1.3rem;
        margin-bottom: 50px;
        font-weight: 300;
        opacity: 0.9;
    }

    .action-buttons {
        display: flex;
        gap: 30px;
        justify-content: center;
        flex-wrap: wrap;
    }

    .action-btn {
        padding: 18px 50px;
        font-size: 1.2rem;
        font-weight: 600;
        border: none;
        border-radius: 50px;
        text-transform: uppercase;
        letter-spacing: 1px;
        transition: all 0.4s ease;
        position: relative;
        overflow: hidden;
        min-width: 200px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.2);
    }

    .action-btn::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
        transition: left 0.5s;
    }

    .action-btn:hover::before {
        left: 100%;
    }

    .login-btn {
        background: var(--gradient-accent);
        color: white;
        border: 2px solid transparent;
    }

    .login-btn:hover {
        transform: translateY(-5px);
        box-shadow: 0 15px 40px rgba(79, 172, 254, 0.4);
        color: white;
    }

    .signup-btn {
        background: transparent;
        color: white;
        border: 2px solid rgba(255,255,255,0.8);
    }

    .signup-btn:hover {
        background: rgba(255,255,255,0.1);
        transform: translateY(-5px);
        box-shadow: 0 15px 40px rgba(255,255,255,0.2);
        color: white;
    }

    /* Floating Elements Animation */
    .floating-elements {
        position: absolute;
        width: 100%;
        height: 100%;
        overflow: hidden;
        z-index: 1;
    }

    .floating-icon {
        position: absolute;
        color: rgba(255,255,255,0.1);
        animation: float 6s ease-in-out infinite;
    }

    .floating-icon:nth-child(1) {
        top: 20%;
        left: 10%;
        animation-delay: 0s;
        font-size: 3rem;
    }

    .floating-icon:nth-child(2) {
        top: 60%;
        right: 15%;
        animation-delay: 1s;
        font-size: 2.5rem;
    }

    .floating-icon:nth-child(3) {
        top: 80%;
        left: 20%;
        animation-delay: 2s;
        font-size: 2rem;
    }

    .floating-icon:nth-child(4) {
        top: 30%;
        right: 25%;
        animation-delay: 3s;
        font-size: 2.8rem;
    }

    .floating-icon:nth-child(5) {
        bottom: 20%;
        right: 10%;
        animation-delay: 4s;
        font-size: 2.2rem;
    }

    .floating-icon:nth-child(6) {
        top: 10%;
        left: 60%;
        animation-delay: 5s;
        font-size: 3.2rem;
    }

    /* Animations */
    @keyframes fadeInUp {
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

    /* Responsive Design */
    @media (max-width: 768px) {
        .welcome-title {
            font-size: 2.5rem;
        }
        
        .action-buttons {
            flex-direction: column;
            align-items: center;
            gap: 20px;
        }
        
        .action-btn {
            min-width: 250px;
            padding: 15px 40px;
        }
        
        .floating-icon {
            display: none;
        }
    }

    @media (max-width: 480px) {
        .welcome-title {
            font-size: 2rem;
        }
        
        .welcome-subtitle {
            font-size: 1.1rem;
        }
    }

    /* Custom scrollbar */
    ::-webkit-scrollbar {
        width: 8px;
    }

    ::-webkit-scrollbar-track {
        background: #f1f1f1;
    }

    ::-webkit-scrollbar-thumb {
        background: var(--gradient-accent);
        border-radius: 4px;
    }

    ::-webkit-scrollbar-thumb:hover {
        background: var(--accent-color);
    }

    /* Loading screen */
    .loading-overlay {
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: var(--gradient-primary);
        display: flex;
        justify-content: center;
        align-items: center;
        z-index: 9999;
        opacity: 1;
        transition: opacity 0.5s ease-out;
    }

    .loading-overlay.fade-out {
        opacity: 0;
        pointer-events: none;
    }

    .loader {
        width: 80px;
        height: 80px;
        border: 8px solid rgba(255,255,255,0.3);
        border-left: 8px solid white;
        border-radius: 50%;
        animation: spin 1s linear infinite;
    }

    @keyframes spin {
        0% { transform: rotate(0deg); }
        100% { transform: rotate(360deg); }
    }

    /* Back to main site link */
    .back-link {
        position: absolute;
        top: 30px;
        right: 30px;
        z-index: 3;
        padding: 10px 20px;
        background: rgba(255,255,255,0.1);
        color: white;
        text-decoration: none;
        border-radius: 25px;
        font-weight: 500;
        transition: all 0.3s ease;
        backdrop-filter: blur(10px);
    }

    .back-link:hover {
        background: rgba(255,255,255,0.2);
        color: white;
        transform: translateY(-2px);
    }

    /* Brand icon instead of image */
    .brand-icon {
        font-size: 8rem;
        color: rgba(255,255,255,0.9);
        margin-bottom: 40px;
        animation: pulse 2s ease-in-out infinite;
        text-shadow: 0 0 30px rgba(255,255,255,0.5);
    }

    @keyframes pulse {
        0%, 100% {
            transform: scale(1);
        }
        50% {
            transform: scale(1.05);
        }
    }
</style>
</head>
<body>

<!-- Loading Screen -->
<div class="loading-overlay" id="loadingOverlay">
    <div class="loader"></div>
</div>

<!-- Back to main site -->
<a href="main.jsp" class="back-link">
    <i class="fas fa-arrow-left me-2"></i>Back to Tripzy
</a>

<!-- Welcome Hero Section -->
<div class="welcome-hero">
    <!-- Floating Elements -->
    <div class="floating-elements">
        <div class="floating-icon"><i class="fas fa-plane"></i></div>
        <div class="floating-icon"><i class="fas fa-mountain"></i></div>
        <div class="floating-icon"><i class="fas fa-camera"></i></div>
        <div class="floating-icon"><i class="fas fa-compass"></i></div>
        <div class="floating-icon"><i class="fas fa-map-marked-alt"></i></div>
        <div class="floating-icon"><i class="fas fa-globe-americas"></i></div>
    </div>

    <div class="welcome-content">
        <!-- Replaced image with travel icon -->
        <div class="brand-icon">
            <i class="fas fa-plane-departure"></i>
        </div>
        
        <h1 class="welcome-title">Welcome to Tripzy</h1>
        <p class="welcome-subtitle">Your gateway to extraordinary adventures and unforgettable memories around the world</p>
        
        <div class="action-buttons">
            <form action="Login.jsp" method="post" style="display: inline;">
                <input type="submit" class="action-btn login-btn" value="Login" />
            </form>
            
            <form action="Register.jsp" method="post" style="display: inline;">
                <input type="submit" class="action-btn signup-btn" value="Sign Up" />
            </form>
        </div>
    </div>
</div>

<script>
// Loading screen
window.addEventListener('load', function() {
    setTimeout(function() {
        document.getElementById('loadingOverlay').classList.add('fade-out');
    }, 1000);
});

// Parallax effect for background
window.addEventListener('scroll', function() {
    const scrolled = window.pageYOffset;
    const parallax = document.querySelector('.welcome-hero');
    const speed = scrolled * 0.5;
    parallax.style.transform = `translateY(${speed}px)`;
});

// Add subtle animations to buttons
document.addEventListener('DOMContentLoaded', function() {
    const buttons = document.querySelectorAll('.action-btn');
    
    buttons.forEach(button => {
        button.addEventListener('mouseenter', function() {
            this.style.transform = 'translateY(-5px) scale(1.05)';
        });
        
        button.addEventListener('mouseleave', function() {
            this.style.transform = 'translateY(0) scale(1)';
        });
    });
});

// Add click animation
document.querySelectorAll('.action-btn').forEach(button => {
    button.addEventListener('click', function(e) {
        // Create ripple effect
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
    
    .action-btn {
        position: relative;
        overflow: hidden;
    }
`;
document.head.appendChild(style);
</script>

</body>
</html>
