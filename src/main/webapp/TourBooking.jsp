<%@ page import="java.util.*" %>
<%@ page import="MASTER.Model.CartItem" %>
<%@ page import="MASTER.Dao.TourDao" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Tour Booking - Tripzy</title>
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
    }

    /* Background Hero */
    .tour-hero {
        position: fixed;
        top: 0;
        left: 0;
        height: 100vh;
        width: 100vw;
        background: linear-gradient(rgba(44,62,80,0.3), rgba(44,62,80,0.4)), 
                    url('https://images.unsplash.com/photo-1469474968028-56623f02e42e') no-repeat center center/cover;
        z-index: -1;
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

    .booking-box {
        max-width: 600px;
        width: 100%;
        background: rgba(255, 255, 255, 0.96);
        border-radius: 20px;
        box-shadow: 0 20px 50px rgba(0, 0, 0, 0.15);
        padding: 35px;
        backdrop-filter: blur(16px);
        border: 1px solid rgba(255, 255, 255, 0.2);
        transition: all 0.3s ease;
        animation: fadeInUp 0.8s ease-out;
    }

    .booking-box:hover {
        transform: translateY(-5px);
        box-shadow: 0 25px 60px rgba(0, 0, 0, 0.2);
    }

    .booking-title {
        text-align: center;
        font-size: 2rem;
        font-weight: 700;
        margin-bottom: 30px;
        background: var(--gradient-success);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 12px;
    }

    .booking-title i {
        font-size: 2.2rem;
        color: var(--secondary-color);
    }

    .tour-image {
        width: 100%;
        max-height: 280px;
        object-fit: cover;
        margin-bottom: 25px;
        border-radius: 15px;
        box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
        transition: all 0.3s ease;
    }

    .tour-image:hover {
        transform: scale(1.02);
        box-shadow: 0 12px 35px rgba(0, 0, 0, 0.15);
    }

    .form-label {
        font-weight: 600;
        color: var(--dark-color);
        font-size: 0.95rem;
        margin-bottom: 8px;
        display: flex;
        align-items: center;
        gap: 8px;
    }

    .form-label i {
        color: var(--accent-color);
        font-size: 0.9rem;
        width: 16px;
    }

    .form-control {
        border-radius: 12px;
        padding: 14px 16px;
        border: 2px solid #e9ecef;
        font-size: 0.95rem;
        transition: all 0.3s ease;
        background: rgba(255, 255, 255, 0.9);
        margin-bottom: 20px;
        font-family: 'Poppins', sans-serif;
    }

    .form-control:focus {
        border-color: var(--accent-color);
        box-shadow: 0 0 0 0.15rem rgba(79, 172, 254, 0.25);
        background: white;
        transform: translateY(-1px);
        outline: none;
    }

    .form-control[readonly] {
        background-color: rgba(233, 236, 239, 0.8);
        color: #495057;
        font-weight: 500;
    }

    .form-control:hover:not([readonly]) {
        border-color: #c0c4c7;
        background: white;
    }

    .quantity-input {
        background: white !important;
        border-color: var(--secondary-color) !important;
    }

    .quantity-input:focus {
        border-color: var(--secondary-color) !important;
        box-shadow: 0 0 0 0.15rem rgba(78, 205, 196, 0.25) !important;
    }

    .total-display {
        background: rgba(67, 233, 123, 0.1);
        border: 1px solid rgba(67, 233, 123, 0.3);
        border-radius: 15px;
        padding: 20px;
        text-align: center;
        margin: 25px 0;
    }

    .total-display .label {
        font-size: 1rem;
        color: var(--dark-color);
        font-weight: 500;
        margin-bottom: 5px;
    }

    .total-amount {
        font-size: 2rem;
        font-weight: 700;
        color: var(--secondary-color);
        text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);
    }

    .btn-confirm {
        background: var(--gradient-success);
        border: none;
        border-radius: 15px;
        padding: 15px 0;
        font-weight: 700;
        font-size: 1.1rem;
        transition: all 0.3s ease;
        box-shadow: 0 8px 25px rgba(67, 233, 123, 0.3);
        position: relative;
        overflow: hidden;
        width: 100%;
        margin-top: 15px;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
    }

    .btn-confirm::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
        transition: left 0.5s;
    }

    .btn-confirm:hover::before {
        left: 100%;
    }

    .btn-confirm:hover {
        background: var(--gradient-accent);
        box-shadow: 0 12px 35px rgba(67, 233, 123, 0.4);
        transform: translateY(-3px);
        color: white;
    }

    .btn-back {
        background: transparent;
        border: 2px solid var(--accent-color);
        border-radius: 15px;
        padding: 12px 0;
        font-weight: 600;
        font-size: 1rem;
        transition: all 0.3s ease;
        color: var(--accent-color);
        width: 100%;
        margin-top: 15px;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 8px;
        text-decoration: none;
    }

    .btn-back:hover {
        background: var(--gradient-accent);
        color: white;
        border-color: transparent;
        box-shadow: 0 8px 25px rgba(79, 172, 254, 0.3);
        transform: translateY(-2px);
        text-decoration: none;
    }

    .no-tour {
        text-align: center;
        padding: 40px;
        color: #666;
    }

    .no-tour i {
        font-size: 4rem;
        color: var(--primary-color);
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
        margin-right: 10px;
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
        .container {
            padding: 15px;
        }

        .booking-box {
            padding: 25px 20px;
        }

        .booking-title {
            font-size: 1.7rem;
            margin-bottom: 25px;
        }

        .floating-icon {
            display: none;
        }

        .total-amount {
            font-size: 1.7rem;
        }
    }

    @media (max-width: 480px) {
        .booking-box {
            padding: 20px 15px;
        }

        .booking-title {
            font-size: 1.5rem;
        }

        .form-control {
            padding: 12px 14px;
            font-size: 0.9rem;
        }

        .btn-confirm,
        .btn-back {
            font-size: 1rem;
            padding: 12px 0;
        }
    }
</style>
<script>
    function updateTotal() {
        let qty = document.getElementById("qty").value;
        let price = parseFloat(document.getElementById("price").value);
        let total = qty * price;
        document.getElementById("total").innerText = "₹" + total.toFixed(2);
    }
    
    window.onload = function() { 
        updateTotal(); 
    }

    // Add loading animation to confirm button
    document.addEventListener('DOMContentLoaded', function() {
        const form = document.querySelector('form');
        const confirmBtn = document.querySelector('.btn-confirm');
        
        if (form && confirmBtn) {
            form.addEventListener('submit', function() {
                confirmBtn.classList.add('btn-loading');
                confirmBtn.innerHTML = '<div class="spinner"></div><span>Booking...</span>';
            });
        }
    });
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
        <div class="floating-icon"><i class="fas fa-suitcase-rolling"></i></div>
    </div>
</div>

<div class="container">
    <div class="booking-box">
        <h3 class="booking-title">
            <i class="fas fa-calendar-check"></i>
            Confirm Your Tour Booking
        </h3>

        <%
            List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
            if(cart == null) cart = new ArrayList<>();

            int tourId = 0;
            if (request.getParameter("id") != null) {
                tourId = Integer.parseInt(request.getParameter("id"));
            }

            TourDao tourDao = new TourDao();
            CartItem lastItem = null;

            try (java.sql.ResultSet rs = tourDao.getTourById(tourId)) {
                if (rs != null && rs.next()) {
                    lastItem = new CartItem();
                    lastItem.setItemId(rs.getInt("id"));
                    lastItem.setItemName(rs.getString("name") + " - " + rs.getString("location"));
                    lastItem.setBookingType("tour");
                    lastItem.setPrice(rs.getDouble("price"));
                    lastItem.setQuantity(0);
                    lastItem.setTotalPrice(rs.getDouble("price"));
                    lastItem.setLocation(rs.getString("location"));
                    lastItem.setDuration(rs.getInt("duration"));
                    lastItem.setImageUrl(rs.getString("image_url"));

                    cart.add(lastItem);
                    session.setAttribute("cart", cart);
                }
            } catch(Exception e) {
                e.printStackTrace();
            }

            if(lastItem == null) {
        %>
                <div class="no-tour">
                    <i class="fas fa-exclamation-triangle"></i>
                    <h4 class='text-danger'>No tour selected!</h4>
                    <p class="text-muted">Please select a tour package to continue with booking.</p>
                    <a href="TourPackages.jsp" class="btn-back mt-3">
                        <i class="fas fa-arrow-left"></i>Back to Tours
                    </a>
                </div>
        <%
            } else {
        %>

        <% if(lastItem.getImageUrl() != null && !lastItem.getImageUrl().trim().isEmpty()){ %>
            <div class="text-center mb-3">
                <img src="<%= lastItem.getImageUrl() %>" alt="Tour Image" class="tour-image">
            </div>
        <% } %>

        <form method="post" action="AddToCartServe">
            <!-- Hidden Inputs -->
            <input type="hidden" name="itemId" value="<%= lastItem.getItemId() %>">
            <input type="hidden" name="itemName" value="<%= lastItem.getItemName() %>">
            <input type="hidden" name="price" id="price" value="<%= lastItem.getPrice() %>">
            <input type="hidden" name="bookingType" value="<%= lastItem.getBookingType() %>">

            <!-- Display Fields -->
            <div class="mb-3">
                <label class="form-label">
                    <i class="fas fa-route"></i> Tour Package
                </label>
                <input type="text" class="form-control" value="<%= lastItem.getItemName() %>" readonly>
            </div>

            <div class="mb-3">
                <label class="form-label">
                    <i class="fas fa-map-marker-alt"></i> Location
                </label>
                <input type="text" class="form-control" value="<%= lastItem.getLocation() %>" readonly>
            </div>

            <div class="mb-3">
                <label class="form-label">
                    <i class="fas fa-calendar-alt"></i> Duration
                </label>
                <input type="text" class="form-control" value="<%= lastItem.getDuration() %> day<%= lastItem.getDuration() > 1 ? "s" : "" %>" readonly>
            </div>

            <div class="mb-3">
                <label class="form-label">
                    <i class="fas fa-rupee-sign"></i> Price per Person
                </label>
                <input type="text" class="form-control" value="₹<%= String.format("%.2f", lastItem.getPrice()) %>" readonly>
            </div>

            <div class="mb-3">
                <label class="form-label">
                    <i class="fas fa-users"></i> Quantity (Persons)
                </label>
                <input type="number" id="qty" name="quantity" class="form-control quantity-input" 
                       value="1" min="1" max="20" onchange="updateTotal()" required>
            </div>

            <div class="total-display">
                <div class="label">Total Amount</div>
                <div class="total-amount" id="total">₹<%= String.format("%.2f", lastItem.getTotalPrice()) %></div>
            </div>

            <div class="text-center">
                <button type="submit" class="btn-confirm">
                    <i class="fas fa-check-circle"></i>
                    <span>Confirm Booking</span>
                </button>
                <a href="TourPackages.jsp" class="btn-back">
                    <i class="fas fa-arrow-left"></i>Back to Tours
                </a>
            </div>
        </form>
        <%
            }
        %>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
</body>
</html>
