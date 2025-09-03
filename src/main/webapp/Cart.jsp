<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="MASTER.Model.CartItem" %>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Your Booking Cart - Tripzy</title>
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
            --gradient-danger: linear-gradient(135deg, #ff416c 0%, #ff4b2b 100%);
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
            padding-top: 80px; /* Account for fixed navbar */
        }

        /* ===== NAVIGATION BAR STYLES ===== */
        .tripzy-navbar {
            background: var(--gradient-primary);
            backdrop-filter: blur(20px);
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            position: fixed;
            top: 0;
            width: 100%;
            z-index: 1030;
            padding: 8px 0;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
        }

        .tripzy-navbar .navbar-brand {
            font-family: 'Poppins', sans-serif;
            font-weight: 700;
            font-size: 1.8rem;
            color: white !important;
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .tripzy-navbar .navbar-brand i {
            font-size: 2rem;
            color: var(--secondary-color);
        }

        .tripzy-navbar .nav-link {
            color: rgba(255, 255, 255, 0.9) !important;
            font-weight: 600;
            font-size: 1rem;
            padding: 8px 16px !important;
            border-radius: 8px;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 8px;
            margin: 0 5px;
        }

        .tripzy-navbar .nav-link:hover {
            color: white !important;
            background: rgba(255, 255, 255, 0.2);
            transform: translateY(-2px);
        }

        .tripzy-navbar .nav-link.active {
            color: white !important;
            background: rgba(255, 255, 255, 0.25);
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }

        .tripzy-navbar .dropdown-menu {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 15px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.15);
        }

        .tripzy-navbar .dropdown-item {
            color: var(--dark-color);
            font-weight: 500;
            padding: 10px 20px;
            border-radius: 10px;
            margin: 2px 5px;
            transition: all 0.3s ease;
        }

        .tripzy-navbar .dropdown-item:hover {
            background: var(--gradient-accent);
            color: white;
            transform: translateX(5px);
        }

        .cart-badge {
            background: var(--gradient-danger);
            color: white;
            border-radius: 50%;
            padding: 2px 8px;
            font-size: 0.8rem;
            font-weight: 700;
            position: absolute;
            top: -5px;
            right: -10px;
            box-shadow: 0 2px 10px rgba(255, 65, 108, 0.3);
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.1); }
            100% { transform: scale(1); }
        }

        /* ===== EXISTING STYLES (kept as is) ===== */
        .cart-hero {
            position: fixed;
            top: 0;
            left: 0;
            height: 100vh;
            width: 100vw;
            background: linear-gradient(rgba(44,62,80,0.3), rgba(44,62,80,0.4)), 
                        url('https://images.unsplash.com/photo-1488646953014-85cb44e25828') no-repeat center center/cover;
            z-index: -1;
            overflow: hidden;
        }

        .cart-hero::before {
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
            padding-top: 30px;
            padding-bottom: 50px;
        }

        .cart-container {
            max-width: 1000px;
            margin: 40px auto;
            background: rgba(255, 255, 255, 0.96);
            border-radius: 20px;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.15);
            padding: 35px;
            backdrop-filter: blur(16px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            transition: all 0.3s ease;
            animation: fadeInUp 0.8s ease-out;
        }

        .cart-container:hover {
            transform: translateY(-5px);
            box-shadow: 0 25px 60px rgba(0, 0, 0, 0.2);
        }

        .cart-title {
            text-align: center;
            font-size: 2.2rem;
            font-weight: 700;
            margin-bottom: 35px;
            background: var(--gradient-success);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }

        .cart-title i {
            font-size: 2.5rem;
            color: var(--secondary-color);
        }

        .section-title {
            font-size: 1.4rem;
            font-weight: 600;
            color: var(--accent-color);
            margin: 30px 0 20px 0;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .section-title i {
            font-size: 1.2rem;
        }

        .table-container {
            background: rgba(255, 255, 255, 0.9);
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
            overflow: hidden;
            margin-bottom: 30px;
        }

        .table {
            margin-bottom: 0;
            font-size: 0.95rem;
        }

        .table-dark {
            background: var(--gradient-success);
            color: white;
        }

        .table-dark th {
            border: none;
            padding: 15px 12px;
            font-weight: 600;
            font-size: 0.9rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .table tbody tr {
            background: rgba(255, 255, 255, 0.9);
            transition: all 0.3s ease;
        }

        .table tbody tr:hover {
            background: rgba(67, 233, 123, 0.1);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        }

        .table tbody td {
            padding: 15px 12px;
            vertical-align: middle;
            border-color: rgba(0, 0, 0, 0.05);
        }

        .booking-type {
            background: var(--gradient-accent);
            color: white;
            padding: 4px 12px;
            border-radius: 15px;
            font-weight: 600;
            font-size: 0.8rem;
            display: inline-block;
            text-transform: capitalize;
        }

        .price-display {
            font-weight: 600;
            color: var(--secondary-color);
        }

        .btn-remove {
            background: var(--gradient-danger);
            border: none;
            color: white;
            padding: 6px 12px;
            border-radius: 10px;
            font-weight: 600;
            font-size: 0.8rem;
            transition: all 0.3s ease;
        }

        .btn-remove:hover {
            background: var(--gradient-secondary);
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 65, 108, 0.3);
        }

        .total-section {
            background: rgba(67, 233, 123, 0.1);
            border: 1px solid rgba(67, 233, 123, 0.3);
            border-radius: 15px;
            padding: 25px;
            text-align: center;
            margin: 30px 0;
        }

        .total-label {
            font-size: 1.2rem;
            color: var(--dark-color);
            font-weight: 500;
            margin-bottom: 10px;
        }

        .total-amount {
            font-size: 2.5rem;
            font-weight: 700;
            color: var(--secondary-color);
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);
        }

        .cart-actions {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 30px;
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

        .btn-confirm {
            background: var(--gradient-success);
            color: white;
            box-shadow: 0 8px 25px rgba(67, 233, 123, 0.3);
        }

        .btn-confirm:hover {
            background: var(--gradient-accent);
            box-shadow: 0 12px 35px rgba(67, 233, 123, 0.4);
            transform: translateY(-3px);
            color: white;
            text-decoration: none;
        }

        .btn-cancel {
            background: var(--gradient-danger);
            color: white;
            box-shadow: 0 8px 25px rgba(255, 65, 108, 0.3);
        }

        .btn-cancel:hover {
            background: var(--gradient-secondary);
            box-shadow: 0 12px 35px rgba(255, 65, 108, 0.4);
            transform: translateY(-3px);
            color: white;
            text-decoration: none;
        }

        .empty-cart {
            text-align: center;
            padding: 40px;
            color: #666;
        }

        .empty-cart i {
            font-size: 4rem;
            color: var(--accent-color);
            margin-bottom: 20px;
            opacity: 0.7;
        }

        /* Loading Animation */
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
            .cart-container {
                margin: 20px;
                padding: 25px 20px;
            }

            .cart-title {
                font-size: 1.8rem;
                margin-bottom: 25px;
            }

            .table {
                font-size: 0.8rem;
            }

            .table-dark th,
            .table tbody td {
                padding: 10px 8px;
            }

            .floating-icon {
                display: none;
            }

            .cart-actions {
                flex-direction: column;
            }

            .btn-action {
                width: 100%;
                justify-content: center;
            }

            .total-amount {
                font-size: 2rem;
            }

            .tripzy-navbar .navbar-brand {
                font-size: 1.5rem;
            }

            .tripzy-navbar .nav-link {
                font-size: 0.9rem;
            }
        }

        @media (max-width: 576px) {
            .cart-container {
                padding: 20px 15px;
            }

            .cart-title {
                font-size: 1.5rem;
            }

            .table {
                font-size: 0.75rem;
            }

            .btn-action {
                font-size: 1rem;
                padding: 12px 20px;
            }
        }
    </style>
</head>
<body>

<!-- ===== TRIPZY NAVIGATION BAR ===== -->
<nav class="navbar navbar-expand-lg tripzy-navbar">
    <div class="container-fluid">
        <a class="navbar-brand" href="index.jsp">
            <i class="fas fa-plane"></i>
            Tripzy
        </a>
        
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" 
                aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
            <span class="navbar-toggler-icon"></span>
        </button>
        
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav me-auto">
                <li class="nav-item">
                    <a class="nav-link" href="op.jsp">
                        <i class="fas fa-home"></i> Home
                    </a>
                </li>
                
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" 
                       aria-expanded="false">
                        <i class="fas fa-suitcase-rolling"></i> Tours
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="TourList.jsp">
                            <i class="fas fa-list me-2"></i> View Tours
                        </a></li>
                        <li><a class="dropdown-item" href="SearchTour.jsp">
                            <i class="fas fa-search me-2"></i> Search Tours
                        </a></li>
                        <li><a class="dropdown-item" href="TourBooking.jsp">
                            <i class="fas fa-calendar-check me-2"></i> Book Tour
                        </a></li>
                    </ul>
                </li>
                
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" 
                       aria-expanded="false">
                        <i class="fas fa-hotel"></i> Hotels
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="HotelList.jsp">
                            <i class="fas fa-search me-2"></i> Search Hotels
                        </a></li>
                        <li><a class="dropdown-item" href="HotelList.jsp">
                            <i class="fas fa-bed me-2"></i> Book Hotel
                        </a></li>
                    </ul>
                </li>
                
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" 
                       aria-expanded="false">
                        <i class="fas fa-plane"></i> Flights
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="SearchFlight.jsp">
                            <i class="fas fa-search me-2"></i> Search Flights
                        </a></li>
                        <li><a class="dropdown-item" href="FlightBooking.jsp">
                            <i class="fas fa-ticket-alt me-2"></i> Book Flight
                        </a></li>
                    </ul>
                </li>
                
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" 
                       aria-expanded="false">
                        <i class="fas fa-train"></i> Trains
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="SearchTrain.jsp">
                            <i class="fas fa-search me-2"></i> Search Trains
                        </a></li>
                        <li><a class="dropdown-item" href="TrainBooking.jsp">
                            <i class="fas fa-subway me-2"></i> Book Train
                        </a></li>
                    </ul>
                </li>
                
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" 
                       aria-expanded="false">
                        <i class="fas fa-utensils"></i> Food
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="FoodList.jsp">
                            <i class="fas fa-list me-2"></i> List
                        </a></li>
                        <li><a class="dropdown-item" href="FoodOrder.jsp">
                            <i class="fas fa-shopping-basket me-2"></i> Order Food
                        </a></li>
                    </ul>
                </li>
            </ul>
            
            <ul class="navbar-nav">
                <li class="nav-item">
                    <a class="nav-link active position-relative" href="Cart.jsp">
                        <i class="fas fa-shopping-cart"></i> Cart
                        <%
                            List<CartItem> navCart = (List<CartItem>) session.getAttribute("cart");
                            int cartItemCount = 0;
                            if (navCart != null) {
                                cartItemCount = navCart.size();
                            }
                        %>
                        <% if (cartItemCount > 0) { %>
                            <span class="cart-badge"><%= cartItemCount %></span>
                        <% } %>
                    </a>
                </li>
                
                <li class="nav-item dropdown">
                    <a class="nav-link dropdown-toggle" href="#" role="button" data-bs-toggle="dropdown" 
                       aria-expanded="false">
                        <i class="fas fa-user"></i> Account
                    </a>
                    <ul class="dropdown-menu">
                        <li><a class="dropdown-item" href="profile.jsp">
                            <i class="fas fa-user-circle me-2"></i> Profile
                        </a></li>
                        
                        <li><hr class="dropdown-divider"></li>
                        <li><a class="dropdown-item" href="Login.jsp">
                            <i class="fas fa-sign-out-alt me-2"></i> Logout
                        </a></li>
                    </ul>
                </li>
            </ul>
        </div>
    </div>
</nav>

<div class="cart-hero">
    <!-- Floating Elements -->
    <div class="floating-elements">
        <div class="floating-icon"><i class="fas fa-shopping-cart"></i></div>
        <div class="floating-icon"><i class="fas fa-ticket-alt"></i></div>
        <div class="floating-icon"><i class="fas fa-suitcase-rolling"></i></div>
        <div class="floating-icon"><i class="fas fa-map-marked-alt"></i></div>
        <div class="floating-icon"><i class="fas fa-calendar-check"></i></div>
    </div>
</div>

<div class="container">
    <div class="cart-container">
        <h2 class="cart-title">
            <i class="fas fa-shopping-cart"></i>
            Your Booking Cart
        </h2>

        <%
            List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
            if (cart == null) {
                cart = new ArrayList<>();
                session.setAttribute("cart", cart);
            }

            double nonHotelTotal = 0;
            double hotelTotal = 0;
        %>

        <!-- Table for Non-Hotel Items -->
        <h3 class="section-title">
            <i class="fas fa-list-alt"></i>
            Other Bookings
        </h3>
        
        <div class="table-container">
            <div class="table-responsive">
                <table class="table table-hover">
                    <thead class="table-dark text-center">
                        <tr>
                            <th><i class="fas fa-tag me-2"></i>Type</th>
                            <th><i class="fas fa-info-circle me-2"></i>Item Name</th>
                            <th><i class="fas fa-rupee-sign me-2"></i>Price</th>
                            <th><i class="fas fa-users me-2"></i>Quantity</th>
                            <th><i class="fas fa-calculator me-2"></i>Total</th>
                            <th><i class="fas fa-cog me-2"></i>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        boolean hasNonHotels = false;
                        for (CartItem ci : cart) {
                            if (!"hotel".equalsIgnoreCase(ci.getBookingType())) {
                                hasNonHotels = true;
                                double total = ci.getTotalPrice();
                                nonHotelTotal += total;
                    %>
                        <tr>
                            <td>
                                <span class="booking-type"><%= ci.getBookingType() %></span>
                            </td>
                            <td><%= ci.getItemName() %></td>
                            <td class="price-display">₹<%= String.format("%.2f", ci.getPrice()) %></td>
                            <td class="text-center"><%= ci.getQuantity() %></td>
                            <td class="price-display">₹<%= String.format("%.2f", total) %></td>
                            <td class="text-center">
                                <form method="post" action="RemoveFromCartServe" style="display: inline;">
                                    <input type="hidden" name="itemId" value="<%= ci.getItemId() %>">
                                    <input type="hidden" name="bookingType" value="<%= ci.getBookingType() %>">
                                    <button type="submit" class="btn-remove" onclick="return confirm('Remove this item from cart?')">
                                        <i class="fas fa-trash-alt"></i> Remove
                                    </button>
                                </form>
                            </td>
                        </tr>
                    <%
                            }
                        }
                        if (!hasNonHotels) {
                    %>
                        <tr>
                            <td colspan="6" class="empty-cart">
                                <i class="fas fa-shopping-cart"></i>
                                <div>No other bookings in your cart.</div>
                                <small class="text-muted">Add tours, flights, or trains to see them here.</small>
                            </td>
                        </tr>
                    <%
                        }
                    %>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- Table for Hotels -->
        <h3 class="section-title">
            <i class="fas fa-hotel"></i>
            Hotel Bookings
        </h3>
        
        <div class="table-container">
            <div class="table-responsive">
                <table class="table table-hover">
                    <thead class="table-dark text-center">
                        <tr>
                            <th><i class="fas fa-hotel me-2"></i>Hotel Name</th>
                            <th><i class="fas fa-map-marker-alt me-2"></i>Location</th>
                            <th><i class="fas fa-rupee-sign me-2"></i>Price/Night</th>
                            <th><i class="fas fa-user me-2"></i>Adults</th>
                            <th><i class="fas fa-child me-2"></i>Children</th>
                            <th><i class="fas fa-bed me-2"></i>Nights</th>
                            <th><i class="fas fa-calculator me-2"></i>Total</th>
                            <th><i class="fas fa-cog me-2"></i>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                    <%
                        boolean hasHotels = false;
                        for (CartItem ci : cart) {
                            if ("hotel".equalsIgnoreCase(ci.getBookingType())) {
                                hasHotels = true;
                                int adults = ci.getQuantity();
                                int children = ci.getChildQty();
                                int nights = ci.getNights();
                                double pricePerNight = ci.getPrice();
                                double total = ((adults * pricePerNight) + (children * pricePerNight * 0.7)) * nights;
                                hotelTotal += total;
                    %>
                        <tr>
                            <td><%= ci.getItemName() %></td>
                            <td><%= ci.getLocation() %></td>
                            <td class="price-display">₹<%= String.format("%.2f", pricePerNight) %></td>
                            <td class="text-center"><%= adults %></td>
                            <td class="text-center"><%= children %></td>
                            <td class="text-center"><%= nights %></td>
                            <td class="price-display">₹<%= String.format("%.2f", total) %></td>
                            <td class="text-center">
                                <form method="post" action="RemoveFromCartServe" style="display: inline;">
                                    <input type="hidden" name="itemId" value="<%= ci.getItemId() %>">
                                    <input type="hidden" name="bookingType" value="<%= ci.getBookingType() %>">
                                    <button type="submit" class="btn-remove" onclick="return confirm('Remove this hotel from cart?')">
                                        <i class="fas fa-trash-alt"></i> Remove
                                    </button>
                                </form>
                            </td>
                        </tr>
                    <%
                            }
                        }
                        if (!hasHotels) {
                    %>
                        <tr>
                            <td colspan="8" class="empty-cart">
                                <i class="fas fa-hotel"></i>
                                <div>No hotel bookings in your cart.</div>
                                <small class="text-muted">Add hotels to see them here.</small>
                            </td>
                        </tr>
                    <%
                        }
                    %>
                    </tbody>
                </table>
            </div>
        </div>

        <!-- Final Grand Total -->
        <div class="total-section">
            <div class="total-label">Grand Total</div>
            <div class="total-amount">₹<%= String.format("%.2f", nonHotelTotal + hotelTotal) %></div>
        </div>

        <div class="cart-actions">
            <form method="post" action="FinalBookingServe">
                <button type="submit" class="btn-action btn-confirm" onclick="return confirm('Confirm your booking? This will process your payment.')">
                    <i class="fas fa-check-circle"></i>
                    <span>Confirm Booking</span>
                </button>
            </form>
            <form method="post" action="CancelBookingServe">
                <button type="submit" class="btn-action btn-cancel" onclick="return confirm('Cancel your entire booking? This will clear your cart.')">
                    <i class="fas fa-times-circle"></i>
                    <span>Cancel Booking</span>
                </button>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
<script>
// Add loading states to action buttons
document.addEventListener('DOMContentLoaded', function() {
    const confirmBtn = document.querySelector('.btn-confirm');
    const cancelBtn = document.querySelector('.btn-cancel');
    
    if (confirmBtn) {
        confirmBtn.closest('form').addEventListener('submit', function() {
            confirmBtn.classList.add('btn-loading');
            confirmBtn.innerHTML = '<div class="spinner"></div><span>Processing...</span>';
        });
    }
    
    if (cancelBtn) {
        cancelBtn.closest('form').addEventListener('submit', function() {
            cancelBtn.classList.add('btn-loading');
            cancelBtn.innerHTML = '<div class="spinner"></div><span>Cancelling...</span>';
        });
    }
});
</script>

</body>
</html>
