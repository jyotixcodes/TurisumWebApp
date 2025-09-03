<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Tripzy - Client Dashboard</title>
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
        --gradient-info: linear-gradient(135deg, #a8edea 0%, #fed6e3 100%);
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
    .client-hero {
        position: relative;
        height: 100vh;
        background: linear-gradient(rgba(44,62,80,0.3), rgba(44,62,80,0.3)), 
                    url('https://images.unsplash.com/photo-1436491865332-7a61a109cc05') no-repeat center center/cover;
        display: flex;
        flex-direction: column;
        overflow: hidden;
    }

    .client-hero::before {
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

    /* Header Navigation */
    .client-header {
        position: relative;
        z-index: 3;
        background: rgba(44, 62, 80, 0.95);
        backdrop-filter: blur(15px);
        padding: 10px 0;
        box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
        border-bottom: 1px solid rgba(255, 255, 255, 0.1);
    }

    .client-brand {
        color: #fff !important;
        font-weight: 700;
        font-size: 1.6rem;
        background: var(--gradient-secondary);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
        text-decoration: none;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .client-brand i {
        color: var(--secondary-color);
        font-size: 1.8rem;
    }

    .client-user {
        display: flex;
        align-items: center;
        gap: 12px;
        color: rgba(255, 255, 255, 0.9);
    }

    .user-avatar {
        width: 35px;
        height: 35px;
        border-radius: 50%;
        background: var(--gradient-accent);
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
        font-weight: 600;
        font-size: 0.9rem;
    }

    .logout-btn {
        background: var(--gradient-secondary);
        color: white;
        border: none;
        padding: 6px 16px;
        border-radius: 20px;
        font-weight: 500;
        transition: all 0.3s ease;
        text-decoration: none;
        font-size: 0.85rem;
    }

    .logout-btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 8px 25px rgba(245, 87, 108, 0.3);
        color: white;
    }

    /* Main Dashboard Content */
    .dashboard-content {
        position: relative;
        z-index: 2;
        flex: 1;
        display: flex;
        flex-direction: column;
        justify-content: center;
        padding: 25px 0;
    }

    .dashboard-title {
        text-align: center;
        margin-bottom: 30px;
        position: relative;
        z-index: 2;
    }

    .dashboard-title h1 {
        font-size: 2.2rem;
        font-weight: 700;
        color: white;
        text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
        margin-bottom: 8px;
    }

    .dashboard-title p {
        font-size: 1rem;
        color: rgba(255, 255, 255, 0.9);
        font-weight: 300;
    }

    /* Client Cards Grid - Fixed to match admin card size */
    .client-cards {
        display: flex;
        flex-wrap: wrap;
        justify-content: center;
        gap: 20px;
        max-width: 1100px;
        margin: 0 auto;
        padding: 0 15px;
        position: relative;
        z-index: 2;
    }

    .client-card {
        background: rgba(255, 255, 255, 0.95);
        backdrop-filter: blur(20px);
        border: 1px solid rgba(255, 255, 255, 0.2);
        border-radius: 16px;
        padding: 20px;
        text-align: center;
        transition: all 0.4s ease;
        box-shadow: 0 12px 30px rgba(0, 0, 0, 0.1);
        position: relative;
        overflow: hidden;
        text-decoration: none;
        color: inherit;
        width: 280px;
        height: fit-content;
        display: flex;
        flex-direction: column;
        justify-content: space-between;
    }

    .client-card::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255,255,255,0.4), transparent);
        transition: left 0.5s;
    }

    .client-card:hover::before {
        left: 100%;
    }

    .client-card:hover {
        transform: translateY(-8px);
        box-shadow: 0 20px 40px rgba(0, 0, 0, 0.2);
        text-decoration: none;
        color: inherit;
    }

    .card-icon {
        width: 60px;
        height: 60px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto 15px;
        font-size: 2rem;
        color: white;
        position: relative;
        z-index: 2;
    }

    .card-icon.tour {
        background: var(--gradient-primary);
        box-shadow: 0 10px 25px rgba(102, 126, 234, 0.3);
    }

    .card-icon.hotel {
        background: var(--gradient-accent);
        box-shadow: 0 10px 25px rgba(79, 172, 254, 0.3);
    }

    .card-icon.flight {
        background: var(--gradient-secondary);
        box-shadow: 0 10px 25px rgba(245, 87, 108, 0.3);
    }

    .card-icon.train {
        background: var(--gradient-success);
        box-shadow: 0 10px 25px rgba(67, 233, 123, 0.3);
    }

    .card-icon.food {
        background: var(--gradient-warning);
        box-shadow: 0 10px 25px rgba(255, 154, 158, 0.3);
    }

    .card-icon.booking {
        background: var(--gradient-info);
        box-shadow: 0 10px 25px rgba(168, 237, 234, 0.3);
    }

    .card-title {
        font-size: 1.1rem;
        font-weight: 600;
        color: var(--dark-color);
        margin-bottom: 8px;
        position: relative;
        z-index: 2;
    }

    .card-description {
        font-size: 0.8rem;
        color: #666;
        margin-bottom: 15px;
        position: relative;
        z-index: 2;
        line-height: 1.4;
    }

    .card-button {
        display: inline-flex;
        align-items: center;
        gap: 6px;
        padding: 8px 20px;
        background: var(--gradient-accent);
        color: white;
        border: none;
        border-radius: 20px;
        font-weight: 500;
        transition: all 0.3s ease;
        text-decoration: none;
        font-size: 0.8rem;
        position: relative;
        z-index: 2;
    }

    .card-button:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(79, 172, 254, 0.4);
        color: white;
        text-decoration: none;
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
        bottom: 25%;
        left: 12%;
        animation-delay: 4s;
        font-size: 2.8rem;
    }

    .floating-icon:nth-child(4) {
        top: 65%;
        right: 18%;
        animation-delay: 1s;
        font-size: 2.2rem;
    }

    .floating-icon:nth-child(5) {
        bottom: 20%;
        right: 8%;
        animation-delay: 3s;
        font-size: 2rem;
    }

    .floating-icon:nth-child(6) {
        top: 45%;
        left: 10%;
        animation-delay: 5s;
        font-size: 2.4rem;
    }

    /* Animations */
    @keyframes float {
        0%, 100% {
            transform: translateY(0px);
        }
        50% {
            transform: translateY(-20px);
        }
    }

    /* Stats Bar */
    .stats-bar {
        background: rgba(255, 255, 255, 0.08);
        backdrop-filter: blur(10px);
        padding: 15px 0;
        margin-top: 25px;
        position: relative;
        z-index: 2;
        border-top: 1px solid rgba(255, 255, 255, 0.1);
    }

    .stat-item {
        text-align: center;
        color: white;
    }

    .stat-number {
        font-size: 1.5rem;
        font-weight: 700;
        display: block;
        margin-bottom: 3px;
    }

    .stat-label {
        font-size: 0.75rem;
        opacity: 0.8;
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        .dashboard-title h1 {
            font-size: 1.8rem;
        }
        
        .client-cards {
            flex-direction: column;
            align-items: center;
            gap: 15px;
            padding: 0 10px;
        }
        
        .client-card {
            width: 90%;
            max-width: 300px;
            padding: 18px 15px;
        }
        
        .floating-icon {
            display: none;
        }

        .dashboard-content {
            padding: 20px 0;
        }

        .client-brand {
            font-size: 1.4rem;
        }

        .card-icon {
            width: 50px;
            height: 50px;
            font-size: 1.6rem;
        }

        .dashboard-title {
            margin-bottom: 20px;
        }
    }

    @media (max-width: 480px) {
        .dashboard-title h1 {
            font-size: 1.6rem;
        }
        
        .client-header {
            padding: 8px 0;
        }
        
        .client-card {
            width: 95%;
        }

        .stats-bar {
            margin-top: 15px;
            padding: 10px 0;
        }

        .stat-number {
            font-size: 1.2rem;
        }
    }

    /* Loading Animation */
    .card-loading {
        opacity: 0;
        animation: fadeInUp 0.6s ease-out forwards;
    }

    .card-loading:nth-child(1) { animation-delay: 0.1s; }
    .card-loading:nth-child(2) { animation-delay: 0.2s; }
    .card-loading:nth-child(3) { animation-delay: 0.3s; }
    .card-loading:nth-child(4) { animation-delay: 0.4s; }
    .card-loading:nth-child(5) { animation-delay: 0.5s; }
    .card-loading:nth-child(6) { animation-delay: 0.6s; }

    @keyframes fadeInUp {
        from {
            opacity: 0;
            transform: translateY(25px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
</style>
</head>
<body>

<div class="client-hero">
    <!-- Floating Elements -->
    <div class="floating-elements">
        <div class="floating-icon"><i class="fas fa-plane"></i></div>
        <div class="floating-icon"><i class="fas fa-hotel"></i></div>
        <div class="floating-icon"><i class="fas fa-train"></i></div>
        <div class="floating-icon"><i class="fas fa-utensils"></i></div>
        <div class="floating-icon"><i class="fas fa-map-marked-alt"></i></div>
        <div class="floating-icon"><i class="fas fa-compass"></i></div>
    </div>

    <!-- Client Header -->
    <header class="client-header">
        <div class="container">
            <div class="row align-items-center">
                <div class="col-md-6">
                    <a href="#" class="client-brand">
                        <i class="fas fa-user-circle"></i>
                        Tripzy Client
                    </a>
                </div>
                <div class="col-md-6">
                    <div class="client-user justify-content-md-end justify-content-start d-flex">
                        <div class="user-avatar">C</div>
                        <div>
                            <div style="font-weight: 600; font-size: 0.9rem;">Welcome Client</div>
                            <div style="font-size: 0.75rem; opacity: 0.7;">Book Your Journey</div>
                        </div>
                        <a href="Login.jsp" class="logout-btn">
                            <i class="fas fa-sign-out-alt me-1"></i>Logout
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </header>

    <!-- Dashboard Content -->
    <div class="dashboard-content">
        <div class="container">
            <div class="dashboard-title">
                <h1>Your Travel Dashboard</h1>
                <p>Book tours, hotels, flights, trains, and dining experiences all in one place</p>
            </div>

            <div class="client-cards">
                <a href="TourList.jsp" class="client-card card-loading">
                    <div class="card-icon tour">
                        <i class="fas fa-map-marked-alt"></i>
                    </div>
                    <h3 class="card-title">Book Tours</h3>
                    <p class="card-description">Discover amazing tour packages and book your perfect adventure</p>
                    <div class="card-button">
                        <i class="fas fa-calendar-check"></i>
                        Book Now
                    </div>
                </a>

                <a href="HotelList.jsp" class="client-card card-loading">
                    <div class="card-icon hotel">
                        <i class="fas fa-hotel"></i>
                    </div>
                    <h3 class="card-title">Book Hotels</h3>
                    <p class="card-description">Find and book comfortable accommodations for your stay</p>
                    <div class="card-button">
                        <i class="fas fa-bed"></i>
                        Book Now
                    </div>
                </a>

                <a href="SearchFlight.jsp" class="client-card card-loading">
                    <div class="card-icon flight">
                        <i class="fas fa-plane"></i>
                    </div>
                    <h3 class="card-title">Book Flights</h3>
                    <p class="card-description">Search and book flights to your favorite destinations</p>
                    <div class="card-button">
                        <i class="fas fa-plane-departure"></i>
                        Book Now
                    </div>
                </a>

                <a href="SearchTrain.jsp" class="client-card card-loading">
                    <div class="card-icon train">
                        <i class="fas fa-train"></i>
                    </div>
                    <h3 class="card-title">Book Trains</h3>
                    <p class="card-description">Reserve train tickets for comfortable railway journeys</p>
                    <div class="card-button">
                        <i class="fas fa-subway"></i>
                        Book Now
                    </div>
                </a>

                <a href="SearchFood.jsp" class="client-card card-loading">
                    <div class="card-icon food">
                        <i class="fas fa-utensils"></i>
                    </div>
                    <h3 class="card-title">Book Dining</h3>
                    <p class="card-description">Reserve tables at amazing restaurants and food experiences</p>
                    <div class="card-button">
                        <i class="fas fa-utensils"></i>
                        Book Now
                    </div>
                </a>

                <a href="Cart.jsp" class="client-card card-loading">
                    <div class="card-icon booking">
                        <i class="fas fa-list-alt"></i>
                    </div>
                    <h3 class="card-title">My Bookings</h3>
                    <p class="card-description">View and manage all your current and past bookings</p>
                    <div class="card-button">
                        <i class="fas fa-eye"></i>
                        View Details
                    </div>
                </a>
            </div>
        </div>

        <!-- Stats Bar -->
        <!-- Professional Version -->
<div class="stats-bar">
    <div class="container">
        <div class="row mb-3">
            <div class="col-12 text-center">
                <h4 style="color: white; font-weight: 600; margin-bottom: 10px;">
                    🌍 Your Trusted Travel Partner 🌍
                </h4>
                <p style="color: rgba(255,255,255,0.9); font-size: 1rem;">
                    "Seamless booking experience with verified partners worldwide. 
                    <br>Your journey starts with a simple click!"
                </p>
            </div>
        </div>
        <div class="row">
            <div class="col-6 col-md-3">
                <div class="stat-item">
                    <span class="stat-number">5M+</span>
                    <span class="stat-label">Happy Travelers</span>
                </div>
            </div>
            <div class="col-6 col-md-3">
                <div class="stat-item">
                    <span class="stat-number">150+</span>
                    <span class="stat-label">Countries Covered</span>
                </div>
            </div>
            <div class="col-6 col-md-3">
                <div class="stat-item">
                    <span class="stat-number">24/7</span>
                    <span class="stat-label">Support Available</span>
                </div>
            </div>
            <div class="col-6 col-md-3">
                <div class="stat-item">
                    <span class="stat-number">99.9%</span>
                    <span class="stat-label">Success Rate</span>
                </div>
            </div>
        </div>
    </div>
</div>



<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
// Add loading animation to cards
document.addEventListener('DOMContentLoaded', function() {
    const cards = document.querySelectorAll('.client-card');
    
    cards.forEach((card, index) => {
        setTimeout(() => {
            card.classList.add('card-loading');
        }, index * 100);
    });

    // Add ripple effect to cards
    cards.forEach(card => {
        card.addEventListener('click', function(e) {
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
                background: rgba(79, 172, 254, 0.3);
                border-radius: 50%;
                transform: scale(0);
                animation: ripple 0.6s linear;
                pointer-events: none;
                z-index: 1;
            `;
            
            this.appendChild(ripple);
            
            setTimeout(() => {
                ripple.remove();
            }, 600);
        });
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

<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
</body>
</html>
