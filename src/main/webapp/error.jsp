<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isErrorPage="true" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Authentication Error - Tripzy</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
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
            --gradient-danger: linear-gradient(135deg, #ff416c 0%, #ff4b2b 100%);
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
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            min-height: 100vh;
        }

        /* Background Hero */
        .error-hero {
            position: fixed;
            top: 0;
            left: 0;
            height: 100vh;
            width: 100vw;
            background: linear-gradient(rgba(44,62,80,0.4), rgba(44,62,80,0.5)), 
                        url('https://images.unsplash.com/photo-1557683311-eac922347aa1') no-repeat center center/cover;
            z-index: -1;
            overflow: hidden;
        }

        .error-hero::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: var(--gradient-danger);
            opacity: 0.15;
            z-index: 1;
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
            color: rgba(255, 255, 255, 0.05);
            animation: float 8s ease-in-out infinite;
        }

        .floating-icon:nth-child(1) {
            top: 15%;
            left: 8%;
            animation-delay: 0s;
            font-size: 2.5rem;
        }

        .floating-icon:nth-child(2) {
            top: 25%;
            right: 10%;
            animation-delay: 2s;
            font-size: 2rem;
        }

        .floating-icon:nth-child(3) {
            bottom: 20%;
            left: 12%;
            animation-delay: 4s;
            font-size: 2.2rem;
        }

        .floating-icon:nth-child(4) {
            top: 65%;
            right: 15%;
            animation-delay: 1s;
            font-size: 1.8rem;
        }

        .floating-icon:nth-child(5) {
            bottom: 35%;
            right: 8%;
            animation-delay: 3s;
            font-size: 2rem;
        }

        @keyframes float {
            0%, 100% {
                transform: translateY(0px);
            }
            50% {
                transform: translateY(-15px);
            }
        }

        .container {
            position: relative;
            z-index: 2;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
        }

        .error-container {
            max-width: 600px;
            width: 100%;
            background: rgba(255, 255, 255, 0.96);
            border-radius: 20px;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.15);
            padding: 50px 40px;
            backdrop-filter: blur(16px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            text-align: center;
            animation: fadeInUp 0.8s ease-out;
        }

        .error-icon {
            font-size: 5rem;
            color: var(--primary-color);
            margin-bottom: 25px;
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.1); }
            100% { transform: scale(1); }
        }

        .error-title {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 20px;
            background: var(--gradient-danger);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .error-message {
            font-size: 1.3rem;
            color: var(--dark-color);
            margin-bottom: 15px;
            font-weight: 500;
        }

        .error-description {
            font-size: 1.1rem;
            color: #666;
            margin-bottom: 35px;
            line-height: 1.8;
        }

        .error-suggestions {
            background: rgba(255, 154, 158, 0.1);
            border: 1px solid rgba(255, 154, 158, 0.3);
            border-radius: 15px;
            padding: 25px;
            margin: 30px 0;
            text-align: left;
        }

        .error-suggestions h5 {
            color: var(--primary-color);
            font-weight: 700;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .error-suggestions ul {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .error-suggestions li {
            color: var(--dark-color);
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 10px;
            font-weight: 500;
        }

        .error-suggestions li i {
            color: var(--accent-color);
            width: 16px;
        }

        .action-buttons {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 35px;
            flex-wrap: wrap;
        }

        .btn-action {
            padding: 15px 30px;
            font-weight: 700;
            font-size: 1.1rem;
            border-radius: 15px;
            border: none;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
            display: flex;
            align-items: center;
            gap: 10px;
            text-decoration: none;
            min-width: 180px;
            justify-content: center;
        }

        .btn-action::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: left 0.5s;
        }

        .btn-action:hover::before {
            left: 100%;
        }

        .btn-login {
            background: var(--gradient-success);
            color: white;
            box-shadow: 0 8px 25px rgba(67, 233, 123, 0.3);
        }

        .btn-login:hover {
            background: var(--gradient-accent);
            box-shadow: 0 12px 35px rgba(67, 233, 123, 0.4);
            transform: translateY(-3px);
            color: white;
            text-decoration: none;
        }

        .btn-home {
            background: var(--gradient-accent);
            color: white;
            box-shadow: 0 8px 25px rgba(79, 172, 254, 0.3);
        }

        .btn-home:hover {
            background: var(--gradient-secondary);
            box-shadow: 0 12px 35px rgba(79, 172, 254, 0.4);
            transform: translateY(-3px);
            color: white;
            text-decoration: none;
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

        /* Responsive Design */
        @media (max-width: 768px) {
            .container {
                padding: 15px;
            }

            .error-container {
                padding: 35px 25px;
            }

            .error-title {
                font-size: 2rem;
            }

            .error-message {
                font-size: 1.2rem;
            }

            .error-description {
                font-size: 1rem;
            }

            .floating-icon {
                display: none;
            }

            .action-buttons {
                flex-direction: column;
                align-items: center;
            }

            .btn-action {
                min-width: auto;
                width: 100%;
                max-width: 280px;
            }
        }

        @media (max-width: 576px) {
            .error-container {
                padding: 30px 20px;
            }

            .error-title {
                font-size: 1.7rem;
            }

            .error-icon {
                font-size: 4rem;
            }

            .btn-action {
                font-size: 1rem;
                padding: 12px 25px;
            }
        }

        /* Loading states */
        .btn-loading {
            pointer-events: none;
            opacity: 0.8;
        }

        .btn-loading .spinner {
            width: 18px;
            height: 18px;
            border: 2px solid rgba(255,255,255,0.3);
            border-left: 2px solid white;
            border-radius: 50%;
            animation: spin 1s linear infinite;
        }

        @keyframes spin {
            0% { transform: rotate(0deg); }
            100% { transform: rotate(360deg); }
        }
    </style>
</head>
<body>

<div class="error-hero">
    <!-- Floating Elements -->
    <div class="floating-elements">
        <div class="floating-icon"><i class="fas fa-exclamation-triangle"></i></div>
        <div class="floating-icon"><i class="fas fa-lock"></i></div>
        <div class="floating-icon"><i class="fas fa-user-times"></i></div>
        <div class="floating-icon"><i class="fas fa-shield-alt"></i></div>
        <div class="floating-icon"><i class="fas fa-key"></i></div>
    </div>
</div>

<div class="container">
    <div class="error-container">
        <div class="error-icon">
            <i class="fas fa-exclamation-triangle"></i>
        </div>
        
        <h1 class="error-title">Access Denied</h1>
        
        <p class="error-message">Invalid Credentials</p>
        
        <p class="error-description">
            The username or password you entered is incorrect. Please check your credentials and try again.
        </p>

        <div class="error-suggestions">
            <h5><i class="fas fa-lightbulb"></i> Suggestions:</h5>
            <ul>
                <li><i class="fas fa-check-circle"></i> Double-check your username and password</li>
                <li><i class="fas fa-eye"></i> Make sure Caps Lock is not enabled</li>
                <li><i class="fas fa-keyboard"></i> Verify you're using the correct keyboard layout</li>
                <li><i class="fas fa-user-shield"></i> Contact administrator if you're still having trouble</li>
            </ul>
        </div>

        <div class="action-buttons">
            <%
                String userType = request.getParameter("type");
                String loginPage = "Login.jsp"; // default
                
                if ("admin".equals(userType)) {
                    loginPage = "adminLogin.jsp";
                } else if ("client".equals(userType)) {
                    loginPage = "clientLogin.jsp";
                }
                // You can add more user types as needed
            %>
            <a href="<%= loginPage %>" class="btn-action btn-login" id="loginBtn">
                <i class="fas fa-sign-in-alt"></i>
                <span>Try Again</span>
            </a>
            <a href="Login.jsp" class="btn-action btn-home" id="homeBtn">
                <i class="fas fa-home"></i>
                <span>Go Home</span>
            </a>
        </div>

        <!-- Additional Info -->
        <div style="margin-top: 40px; padding-top: 25px; border-top: 1px solid #e9ecef;">
            <p style="color: #666; font-size: 0.9rem; margin: 0;">
                <i class="fas fa-info-circle me-2"></i>
                If you continue to experience login issues, please contact support at 
                <a href="mailto:support@tripzy.com" style="color: var(--accent-color); text-decoration: none;">
                    support@tripzy.com
                </a>
            </p>
        </div>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
<script>
document.addEventListener('DOMContentLoaded', function() {
    const loginBtn = document.getElementById('loginBtn');
    const homeBtn = document.getElementById('homeBtn');
    
    // Add loading state to login button
    loginBtn.addEventListener('click', function() {
        this.classList.add('btn-loading');
        this.innerHTML = '<div class="spinner"></div><span>Redirecting...</span>';
    });
    
    // Add loading state to home button
    homeBtn.addEventListener('click', function() {
        this.classList.add('btn-loading');
        this.innerHTML = '<div class="spinner"></div><span>Going Home...</span>';
    });
    
    // Auto-focus on page load (accessibility)
    loginBtn.focus();
});

// Add keyboard navigation
document.addEventListener('keydown', function(e) {
    if (e.key === 'Enter') {
        document.getElementById('loginBtn').click();
    }
    if (e.key === 'Escape') {
        document.getElementById('homeBtn').click();
    }
});
</script>

</body>
</html>
