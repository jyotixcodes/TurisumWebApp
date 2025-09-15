<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Tour Management - Tripzy</title>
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
        background: #f8f9fa;
        height: 100vh;
    }

    /* Background Hero */
    .tour-hero {
        position: relative;
        height: 100vh;
        background: linear-gradient(rgba(44,62,80,0.4), rgba(44,62,80,0.5)), 
                        url('https://images.unsplash.com/photo-1469474968028-56623f02e42e') no-repeat center center/cover;
        display: flex;
        justify-content: center;
        align-items: center;
        flex-direction: column;
        color: white;
        text-align: center;
        overflow: hidden;
    }

    .tour-hero::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: var(--gradient-primary);
        opacity: 0.2;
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
        color: rgba(255, 255, 255, 0.06);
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

    /* Main Content Container */
    .tour-content {
        position: relative;
        z-index: 2;
        animation: fadeInUp 1s ease-out;
        max-width: 500px;
        width: 90%;
    }

    .tour-card {
        background: rgba(255, 255, 255, 0.95);
        backdrop-filter: blur(20px);
        border: 1px solid rgba(255, 255, 255, 0.2);
        border-radius: 20px;
        padding: 35px 30px;
        box-shadow: 0 20px 50px rgba(0, 0, 0, 0.15);
        text-align: center;
        position: relative;
        overflow: hidden;
        transition: all 0.4s ease;
    }

    .tour-card::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255,255,255,0.4), transparent);
        transition: left 0.5s;
    }

    .tour-card:hover::before {
        left: 100%;
    }

    .tour-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 25px 60px rgba(0, 0, 0, 0.2);
    }

    .tour-icon {
        width: 80px;
        height: 80px;
        background: var(--gradient-warning);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto 20px;
        font-size: 2.5rem;
        color: white;
        box-shadow: 0 10px 30px rgba(255, 154, 158, 0.3);
        transition: all 0.4s ease;
    }

    .tour-icon:hover {
        transform: scale(1.1);
        box-shadow: 0 15px 40px rgba(255, 154, 158, 0.4);
    }

    .tour-title {
        font-size: 2rem;
        font-weight: 700;
        margin-bottom: 25px;
        background: var(--gradient-warning);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
    }

    .action-buttons {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 15px;
        margin-top: 25px;
    }

    .btn-tour {
        display: flex;
        align-items: center;
        gap: 8px;
        justify-content: center;
        width: 100%;
        background: var(--gradient-warning);
        color: white;
        border: none;
        border-radius: 15px;
        font-weight: 600;
        font-size: 0.9rem;
        padding: 12px 8px;
        transition: all 0.3s ease;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        position: relative;
        overflow: hidden;
        box-shadow: 0 5px 20px rgba(255, 154, 158, 0.3);
        text-decoration: none;
        border: 2px solid transparent;
    }

    .btn-tour::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
        transition: left 0.5s;
    }

    .btn-tour:hover::before {
        left: 100%;
    }

    .btn-tour:hover {
        background: var(--gradient-secondary);
        color: white;
        box-shadow: 0 8px 25px rgba(245, 87, 108, 0.4);
        transform: translateY(-2px);
        text-decoration: none;
    }

    .btn-tour i {
        font-size: 1rem;
    }

    /* Specific button colors */
    .btn-add {
        background: var(--gradient-success);
        box-shadow: 0 5px 20px rgba(67, 233, 123, 0.3);
    }

    .btn-add:hover {
        background: var(--gradient-success);
        box-shadow: 0 8px 25px rgba(67, 233, 123, 0.4);
    }

    .btn-delete {
        background: var(--gradient-secondary);
        box-shadow: 0 5px 20px rgba(245, 87, 108, 0.3);
    }

    .btn-delete:hover {
        background: var(--gradient-secondary);
        box-shadow: 0 8px 25px rgba(245, 87, 108, 0.4);
    }

    .btn-search {
        background: var(--gradient-accent);
        box-shadow: 0 5px 20px rgba(79, 172, 254, 0.3);
    }

    .btn-search:hover {
        background: var(--gradient-accent);
        box-shadow: 0 8px 25px rgba(79, 172, 254, 0.4);
    }

    .btn-list {
        background: var(--gradient-primary);
        box-shadow: 0 5px 20px rgba(102, 126, 234, 0.3);
    }

    .btn-list:hover {
        background: var(--gradient-primary);
        box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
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
        .tour-card {
            padding: 25px 20px;
            margin: 20px;
        }

        .tour-title {
            font-size: 1.7rem;
            margin-bottom: 20px;
        }

        .tour-icon {
            width: 70px;
            height: 70px;
            font-size: 2rem;
            margin-bottom: 15px;
        }

        .action-buttons {
            grid-template-columns: 1fr;
            gap: 12px;
            margin-top: 20px;
        }

        .btn-tour {
            font-size: 0.85rem;
            padding: 10px;
        }

        .floating-icon {
            display: none;
        }
    }

    @media (max-width: 480px) {
        .tour-card {
            padding: 20px 15px;
        }

        .tour-title {
            font-size: 1.5rem;
        }

        .tour-icon {
            width: 60px;
            height: 60px;
            font-size: 1.8rem;
        }

        .btn-tour {
            font-size: 0.8rem;
            padding: 8px;
        }
    }
</style>
<script>
    // Show alert if URL has success parameter
    window.onload = function() {
        const urlParams = new URLSearchParams(window.location.search);
        if (urlParams.get('success') === '1') {
            alert("Operation completed successfully!");
        }
    }

    // Add loading animation to buttons
    document.addEventListener('DOMContentLoaded', function() {
        const buttons = document.querySelectorAll('.btn-tour');
        
        buttons.forEach((button, index) => {
            setTimeout(() => {
                button.style.opacity = '1';
                button.style.transform = 'translateY(0)';
            }, (index + 1) * 100);
        });

        // Add ripple effect to buttons
        buttons.forEach(button => {
            button.addEventListener('click', function(e) {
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
                    z-index: 0;
                `;
                
                this.appendChild(ripple);
                
                setTimeout(() => {
                    ripple.remove();
                }, 600);
            });
        });
    });

    // Add CSS for animations
    const style = document.createElement('style');
    style.textContent = `
        @keyframes ripple {
            to {
                transform: scale(2);
                opacity: 0;
            }
        }
        
        .btn-tour {
            opacity: 0;
            transform: translateY(20px);
            transition: all 0.6s ease;
        }
    `;
    document.head.appendChild(style);
</script>
</head>
<body>

<div class="tour-hero">
    <!-- Floating Elements -->
    <div class="floating-elements">
        <div class="floating-icon"><i class="fas fa-map-marked-alt"></i></div>
        <div class="floating-icon"><i class="fas fa-mountain"></i></div>
        <div class="floating-icon"><i class="fas fa-camera"></i></div>
        <div class="floating-icon"><i class="fas fa-compass"></i></div>
        <div class="floating-icon"><i class="fas fa-globe-americas"></i></div>
    </div>

    <div class="tour-content">
        <div class="tour-card">
            <div class="tour-icon">
                <i class="fas fa-map-marked-alt"></i>
            </div>

            <h2 class="tour-title">Tour Management</h2>

            <div class="action-buttons">
                <form action="TourDetailsAdd.jsp" method="post">
                    <input type="submit" class="btn-tour btn-add" value="Add Tour"/>
                </form>
                
                <form action="TourDetailsDelete.jsp" method="post">
                    <input type="submit" class="btn-tour btn-delete" value="Delete Tour"/>
                </form>

                <form action="SearchTours.jsp" method="post">
                    <input type="submit" class="btn-tour btn-search" value="Search Tour"/>
                </form>
                
                <form action="TourList.jsp" method="post">
                    <input type="submit" class="btn-tour btn-list" value="Tour List"/>
                </form>
            </div>
        </div>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
</body>
</html>
