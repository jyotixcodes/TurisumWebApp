<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, MASTER.Model.CartItem" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Profile - Tripzy</title>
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
            padding-top: 80px;
        }

        /* Background Hero */
        .profile-hero {
            position: fixed;
            top: 0;
            left: 0;
            height: 100vh;
            width: 100vw;
          background: linear-gradient(rgba(44,62,80,0.3), rgba(44,62,80,0.4)), 
            url('https://images.unsplash.com/photo-1517400508447-f8dd518b86db') no-repeat center center/cover;

            z-index: -1;
            overflow: hidden;
        }

        .profile-hero::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: var(--gradient-primary);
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
            font-size: 3rem;
        }

        .floating-icon:nth-child(2) {
            top: 25%;
            right: 10%;
            animation-delay: 2s;
            font-size: 2.5rem;
        }

        .floating-icon:nth-child(3) {
            bottom: 20%;
            left: 12%;
            animation-delay: 4s;
            font-size: 2.8rem;
        }

        .floating-icon:nth-child(4) {
            top: 65%;
            right: 15%;
            animation-delay: 1s;
            font-size: 2.2rem;
        }

        .floating-icon:nth-child(5) {
            bottom: 35%;
            right: 8%;
            animation-delay: 3s;
            font-size: 2.6rem;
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
            max-width: 1000px;
            margin: 0 auto;
            padding: 40px 20px;
        }

        .profile-container {
            background: rgba(255, 255, 255, 0.96);
            border-radius: 20px;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.15);
            padding: 40px;
            backdrop-filter: blur(16px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            animation: fadeInUp 0.8s ease-out;
        }

        .profile-header {
            display: flex;
            align-items: center;
            gap: 30px;
            margin-bottom: 40px;
            padding-bottom: 30px;
            border-bottom: 2px solid rgba(0, 0, 0, 0.1);
        }

        .profile-avatar {
            display: flex;
            align-items: center;
            justify-content: center;
            width: 140px;
            height: 140px;
            border-radius: 50%;
            background: var(--gradient-accent);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
            transition: all 0.3s ease;
        }

        .profile-avatar:hover {
            transform: scale(1.05);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.25);
        }

        .profile-avatar i {
            font-size: 4rem;
            color: white;
        }

        .profile-info h1 {
            font-size: 2.5rem;
            font-weight: 700;
            background: var(--gradient-success);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 10px;
        }

        .profile-detail {
            display: flex;
            align-items: center;
            gap: 12px;
            font-size: 1.1rem;
            color: var(--dark-color);
            margin-bottom: 8px;
            font-weight: 500;
        }

        .profile-detail i {
            color: var(--accent-color);
            width: 20px;
            text-align: center;
        }

        .btn-edit {
            background: var(--gradient-success);
            border: none;
            color: white;
            padding: 12px 30px;
            border-radius: 15px;
            font-weight: 700;
            font-size: 1rem;
            margin-top: 20px;
            transition: all 0.3s ease;
            box-shadow: 0 8px 25px rgba(67, 233, 123, 0.3);
            display: flex;
            align-items: center;
            gap: 10px;
            text-decoration: none;
        }

        .btn-edit:hover {
            background: var(--gradient-accent);
            transform: translateY(-2px);
            box-shadow: 0 12px 35px rgba(67, 233, 123, 0.4);
            color: white;
            text-decoration: none;
        }

        .section-title {
            font-size: 1.8rem;
            font-weight: 700;
            color: var(--accent-color);
            margin: 40px 0 25px 0;
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 40px;
        }

        .stat-card {
            background: rgba(255, 255, 255, 0.9);
            border-radius: 15px;
            padding: 25px;
            text-align: center;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.15);
        }

        .stat-icon {
            font-size: 2.5rem;
            margin-bottom: 15px;
            color: var(--secondary-color);
        }

        .stat-number {
            font-size: 2.2rem;
            font-weight: 700;
            color: var(--primary-color);
            margin-bottom: 5px;
        }

        .stat-label {
            color: var(--dark-color);
            font-weight: 500;
            font-size: 0.95rem;
        }

        .bookings-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 20px;
        }

        .booking-card {
            background: rgba(255, 255, 255, 0.9);
            border-radius: 15px;
            padding: 20px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
            border-left: 4px solid var(--accent-color);
        }

        .booking-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.15);
        }

        .booking-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }

        .booking-type {
            background: var(--gradient-accent);
            color: white;
            padding: 4px 12px;
            border-radius: 15px;
            font-size: 0.8rem;
            font-weight: 600;
            text-transform: uppercase;
        }

        .booking-title {
            font-size: 1.1rem;
            font-weight: 600;
            color: var(--dark-color);
            margin-bottom: 8px;
        }

        .booking-details {
            color: #666;
            font-size: 0.95rem;
            margin-bottom: 6px;
        }

        .booking-price {
            font-size: 1.3rem;
            font-weight: 700;
            color: var(--secondary-color);
            margin-top: 10px;
        }

        .no-bookings {
            text-align: center;
            padding: 60px 20px;
            color: #666;
            grid-column: 1 / -1;
        }

        .no-bookings i {
            font-size: 4rem;
            color: var(--accent-color);
            margin-bottom: 20px;
            opacity: 0.7;
        }

        .view-cart-section {
            text-align: center;
            margin-top: 40px;
            padding-top: 30px;
            border-top: 2px solid rgba(0, 0, 0, 0.1);
        }

        .btn-view-cart {
            background: var(--gradient-success);
            color: white;
            border: none;
            padding: 15px 40px;
            border-radius: 15px;
            font-weight: 700;
            font-size: 1.2rem;
            transition: all 0.3s ease;
            box-shadow: 0 8px 25px rgba(67, 233, 123, 0.3);
            display: inline-flex;
            align-items: center;
            gap: 12px;
            text-decoration: none;
        }

        .btn-view-cart:hover {
            background: var(--gradient-accent);
            transform: translateY(-3px);
            box-shadow: 0 12px 35px rgba(67, 233, 123, 0.4);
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
            .profile-header {
                flex-direction: column;
                text-align: center;
                gap: 20px;
            }

            .profile-info h1 {
                font-size: 2rem;
            }

            .stats-grid {
                grid-template-columns: repeat(2, 1fr);
            }

            .bookings-grid {
                grid-template-columns: 1fr;
            }

            .floating-icon {
                display: none;
            }

            .profile-avatar {
                width: 120px;
                height: 120px;
            }

            .profile-avatar i {
                font-size: 3rem;
            }
        }

        @media (max-width: 576px) {
            .container {
                padding: 20px 10px;
            }

            .profile-container {
                padding: 25px 20px;
            }

            .stats-grid {
                grid-template-columns: 1fr;
            }

            .profile-info h1 {
                font-size: 1.8rem;
            }
        }
    </style>
</head>
<body>

<div class="profile-hero">
    <!-- Floating Elements -->
    <div class="floating-elements">
        <div class="floating-icon"><i class="fas fa-user-circle"></i></div>
        <div class="floating-icon"><i class="fas fa-cog"></i></div>
        <div class="floating-icon"><i class="fas fa-address-card"></i></div>
        <div class="floating-icon"><i class="fas fa-heart"></i></div>
        <div class="floating-icon"><i class="fas fa-star"></i></div>
    </div>
</div>

<div class="container">
    <div class="profile-container">
        
        <!-- Profile Header -->
        <div class="profile-header">
            <div class="profile-avatar">
                <i class="fas fa-user"></i>
            </div>
            
            <div class="profile-info">
                <h1><%= session.getAttribute("customerName") != null ? session.getAttribute("customerName") : "John Doe" %></h1>
                
                <div class="profile-detail">
                    <i class="fas fa-envelope"></i>
                    <span><%= session.getAttribute("email") != null ? session.getAttribute("email") : "john.doe@example.com" %></span>
                </div>
                
                <div class="profile-detail">
                    <i class="fas fa-phone"></i>
                    <span><%= session.getAttribute("phone") != null ? session.getAttribute("phone") : "+91 98765 43210" %></span>
                </div>
                
                <div class="profile-detail">
                    <i class="fas fa-calendar-alt"></i>
                    <span>Member since <%= new java.text.SimpleDateFormat("MMMM yyyy").format(new java.util.Date()) %></span>
                </div>
                
                
            </div>
        </div>

        <!-- Statistics -->
        <h2 class="section-title">
            <i class="fas fa-chart-bar"></i>
            Your Travel Stats
        </h2>
        
        <div class="stats-grid">
            <%
                List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
                int totalBookings = cart != null ? cart.size() : 0;
                double totalSpent = 0;
                int hotelBookings = 0;
                int otherBookings = 0;
                
                if (cart != null) {
                    for (CartItem item : cart) {
                        totalSpent += item.getTotalPrice();
                        if ("hotel".equalsIgnoreCase(item.getBookingType())) {
                            hotelBookings++;
                        } else {
                            otherBookings++;
                        }
                    }
                }
            %>
            
            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-suitcase"></i></div>
                <div class="stat-number"><%= totalBookings %></div>
                <div class="stat-label">Total Bookings</div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-rupee-sign"></i></div>
                <div class="stat-number">₹<%= String.format("%.0f", totalSpent) %></div>
                <div class="stat-label">Total Spent</div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-hotel"></i></div>
                <div class="stat-number"><%= hotelBookings %></div>
                <div class="stat-label">Hotels Booked</div>
            </div>
            
            <div class="stat-card">
                <div class="stat-icon"><i class="fas fa-star"></i></div>
                <div class="stat-number">4.8</div>
                <div class="stat-label">Average Rating</div>
            </div>
        </div>

        <!-- Recent Bookings -->
        <h2 class="section-title">
            <i class="fas fa-history"></i>
            Recent Bookings
        </h2>
        
        <div class="bookings-grid">
            <%
                if (cart != null && !cart.isEmpty()) {
                    for (CartItem item : cart) {
            %>
                <div class="booking-card">
                    <div class="booking-header">
                        <span class="booking-type"><%= item.getBookingType() %></span>
                        <small style="color: #666;"><%= new java.text.SimpleDateFormat("dd MMM yyyy").format(new java.util.Date()) %></small>
                    </div>
                    
                    <div class="booking-title"><%= item.getItemName() %></div>
                    
                    <div class="booking-details">
                        <i class="fas fa-users me-2"></i>Quantity: <%= item.getQuantity() %>
                    </div>
                    
                    <div class="booking-details">
                        <i class="fas fa-info-circle me-2"></i>Status: <span style="color: #28a745; font-weight: 600;">Confirmed</span>
                    </div>
                    
                    <div class="booking-price">₹<%= String.format("%.2f", item.getTotalPrice()) %></div>
                </div>
            <%
                    }
                } else {
            %>
                <div class="no-bookings">
                    <i class="fas fa-calendar-times"></i>
                    <h4>No Bookings Yet</h4>
                    <p class="text-muted">Start exploring and book your first trip with us!</p>
                </div>
            <%
                }
            %>
        </div>

        <!-- View Cart Section -->
        <div class="view-cart-section">
            <a href="Cart.jsp" class="btn-view-cart">
                <i class="fas fa-shopping-cart"></i>
                View Cart
            </a>
        </div>

    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
<script>
// Add some interactive animations
document.addEventListener('DOMContentLoaded', function() {
    const cards = document.querySelectorAll('.stat-card, .booking-card');
    const observer = new IntersectionObserver((entries) => {
        entries.forEach((entry, index) => {
            if (entry.isIntersecting) {
                setTimeout(() => {
                    entry.target.style.opacity = '1';
                    entry.target.style.transform = 'translateY(0)';
                }, index * 100);
            }
        });
    }, { threshold: 0.1 });

    cards.forEach(card => {
        card.style.opacity = '0';
        card.style.transform = 'translateY(20px)';
        card.style.transition = 'opacity 0.6s ease, transform 0.6s ease';
        observer.observe(card);
    });
});
</script>

</body>
</html>
