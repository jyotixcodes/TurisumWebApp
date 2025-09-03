<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Tripzy - Create Account</title>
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
        height: 100vh;
        background: var(--gradient-primary);
        display: flex;
        justify-content: center;
        align-items: center;
    }

    .register-container {
        background: rgba(255, 255, 255, 0.95);
        backdrop-filter: blur(20px);
        border: 1px solid rgba(255, 255, 255, 0.2);
        border-radius: 20px;
        padding: 40px;
        box-shadow: 0 20px 50px rgba(0, 0, 0, 0.3);
        text-align: center;
        position: relative;
        overflow: hidden;
        max-width: 500px;
        width: 90%;
    }

    .register-title {
        font-size: 2.5rem;
        font-weight: 700;
        margin-bottom: 15px;
        background: var(--gradient-secondary);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
    }

    .register-subtitle {
        color: #666;
        margin-bottom: 30px;
        font-size: 1rem;
        font-weight: 400;
    }

    .form-group {
        margin-bottom: 20px;
        text-align: left;
    }

    .form-label {
        font-weight: 600;
        color: var(--dark-color);
        margin-bottom: 8px;
        font-size: 0.9rem;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .form-control {
        border: 2px solid #e9ecef;
        border-radius: 12px;
        padding: 12px 15px;
        font-size: 0.95rem;
        transition: all 0.3s ease;
        background: rgba(255, 255, 255, 0.9);
        width: 100%;
    }

    .form-control:focus {
        border-color: var(--accent-color);
        box-shadow: 0 0 0 0.15rem rgba(69, 183, 209, 0.25);
        background: white;
        outline: none;
    }

    .form-row {
        display: flex;
        gap: 15px;
    }

    .form-row .form-group {
        flex: 1;
    }

    .form-check {
        margin: 20px 0;
        text-align: left;
    }

    .form-check-input:checked {
        background-color: var(--accent-color);
        border-color: var(--accent-color);
    }

    .form-check-label {
        font-size: 0.9rem;
        color: #666;
    }

    .form-check-label a {
        color: var(--accent-color);
        text-decoration: none;
        font-weight: 500;
    }

    .form-check-label a:hover {
        text-decoration: underline;
    }

    .register-btn {
        width: 100%;
        padding: 15px;
        font-size: 1.1rem;
        font-weight: 600;
        border: none;
        border-radius: 12px;
        background: var(--gradient-secondary);
        color: white;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        transition: all 0.4s ease;
        margin: 20px 0 15px 0;
        cursor: pointer;
    }

    .register-btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 12px 30px rgba(240, 147, 251, 0.4);
    }

    .register-links {
        margin-top: 20px;
        padding-top: 20px;
        border-top: 1px solid #e9ecef;
        font-size: 0.9rem;
    }

    .register-links a {
        color: var(--accent-color);
        text-decoration: none;
        font-weight: 500;
    }

    .register-links a:hover {
        text-decoration: underline;
    }

    .back-link {
        position: absolute;
        top: 20px;
        left: 20px;
        padding: 10px 20px;
        background: rgba(255, 255, 255, 0.1);
        color: white;
        text-decoration: none;
        border-radius: 20px;
        font-weight: 500;
        transition: all 0.3s ease;
        backdrop-filter: blur(10px);
        border: 1px solid rgba(255, 255, 255, 0.2);
    }

    .back-link:hover {
        background: rgba(255, 255, 255, 0.2);
        color: white;
        text-decoration: none;
    }

    @media (max-width: 768px) {
        .register-container {
            max-width: 95%;
            padding: 25px;
        }
        
        .register-title {
            font-size: 2rem;
        }
        
        .form-row {
            flex-direction: column;
            gap: 0;
        }
    }
</style>
</head>
<body>

<!-- Back to Login -->
<a href="Login.jsp" class="back-link">
    <i class="fas fa-arrow-left me-2"></i>Back to Login
</a>

<div class="register-container">
    <h2 class="register-title">Join Tripzy</h2>
    <p class="register-subtitle">Create your account and start your journey with us</p>

    <form action="RegisterServe" method="post" id="registerForm">
        <div class="form-row">
            <div class="form-group">
                <label for="uname" class="form-label">
                    <i class="fas fa-user"></i> Username
                </label>
                <input 
                    type="text" 
                    class="form-control" 
                    name="uname" 
                    id="uname"
                    placeholder="Choose a username"
                    required
                />
            </div>
            <div class="form-group">
                <label for="uemail" class="form-label">
                    <i class="fas fa-envelope"></i> Email Address
                </label>
                <input 
                    type="email" 
                    class="form-control" 
                    name="uemail" 
                    id="uemail"
                    placeholder="your.email@example.com"
                    required
                />
            </div>
        </div>

        <div class="form-row">
            <div class="form-group">
                <label for="fname" class="form-label">
                    <i class="fas fa-user-circle"></i> First Name
                </label>
                <input 
                    type="text" 
                    class="form-control" 
                    name="fname" 
                    id="fname"
                    placeholder="Enter your first name"
                    required
                />
            </div>
            <div class="form-group">
                <label for="lname" class="form-label">
                    <i class="fas fa-user-circle"></i> Last Name
                </label>
                <input 
                    type="text" 
                    class="form-control" 
                    name="lname" 
                    id="lname"
                    placeholder="Enter your last name"
                    required
                />
            </div>
        </div>

        <div class="form-group">
            <label for="pnumber" class="form-label">
                <i class="fas fa-phone"></i> Phone Number
            </label>
            <input 
                type="tel" 
                class="form-control" 
                name="pnumber" 
                id="pnumber"
                placeholder="Enter your phone number"
                required
            />
        </div>

        <div class="form-group">
            <label for="pass" class="form-label">
                <i class="fas fa-lock"></i> Password
            </label>
            <input 
                type="password" 
                class="form-control" 
                name="pass" 
                id="pass"
                placeholder="Create a strong password"
                required
            />
        </div>

        <div class="form-check">
            <input type="checkbox" class="form-check-input" id="terms" required>
            <label class="form-check-label" for="terms">
                I agree to Tripzy's <a href="#" target="_blank">Terms & Conditions</a> and <a href="#" target="_blank">Privacy Policy</a>
            </label>
        </div>
        
        <button type="submit" class="register-btn">
            <i class="fas fa-user-plus me-2"></i>
            Create My Account
        </button>
    </form>

    <div class="register-links">
        <div class="text-center">
            <span style="color: #666;">Already have an account? </span>
            <a href="Login.jsp">
                <i class="fas fa-sign-in-alt me-1"></i>Sign In
            </a>
        </div>
    </div>
</div>

<script>
// Simple form submission without interference
document.getElementById('registerForm').addEventListener('submit', function() {
    const btn = this.querySelector('.register-btn');
    btn.disabled = true;
    btn.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i>Creating Account...';
});
</script>

</body>
</html>
