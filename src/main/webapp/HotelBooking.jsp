<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="MASTER.Dao.HotelDao" %>
<%@ page import="MASTER.Model.CartItem" %>
<%@ page import="MASTER.Dto.HotelDto" %>
<%@ page import="java.util.*" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hotel Booking - Tripzy</title>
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

        .hotel-hero {
            position: fixed;
            top: 0;
            left: 0;
            height: 100vh;
            width: 100vw;
            background: linear-gradient(rgba(44,62,80,0.3), rgba(44,62,80,0.4)), 
                        url('https://images.unsplash.com/photo-1566073771259-6a8506099945') no-repeat center center/cover;
            z-index: -1;
            overflow: hidden;
        }

        .hotel-hero::before {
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
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
        }

        .booking-box {
            max-width: 750px;
            width: 100%;
            background: rgba(255, 255, 255, 0.96);
            border-radius: 20px;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.15);
            padding: 40px;
            backdrop-filter: blur(16px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            animation: fadeInUp 0.8s ease-out;
        }

        .booking-box:hover {
            transform: translateY(-5px);
            box-shadow: 0 25px 60px rgba(0, 0, 0, 0.2);
        }

        .booking-title {
            text-align: center;
            font-size: 2.2rem;
            font-weight: 700;
            margin-bottom: 30px;
            background: var(--gradient-success);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }

        .booking-title i {
            font-size: 2.5rem;
            color: var(--secondary-color);
        }

        .hotel-image {
            width: 100%;
            max-height: 300px;
            object-fit: cover;
            border-radius: 15px;
            margin-bottom: 25px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.2);
            transition: transform 0.3s ease;
        }

        .hotel-image:hover {
            transform: scale(1.02);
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

        .quantity-inputs {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
        }

        .quantity-input {
            background: white !important;
            border-color: var(--secondary-color) !important;
            max-width: 120px;
        }

        .total-display {
            background: rgba(67, 233, 123, 0.1);
            border: 1px solid rgba(67, 233, 123, 0.3);
            border-radius: 15px;
            padding: 25px;
            text-align: center;
            margin: 25px 0;
        }

        .total-amount {
            font-size: 2.2rem;
            font-weight: 700;
            color: var(--secondary-color);
        }

        .btn-confirm {
            background: var(--gradient-success);
            border: none;
            border-radius: 15px;
            padding: 15px 0;
            font-weight: 700;
            font-size: 1.1rem;
            width: 100%;
            color: white;
            margin-bottom: 15px;
            transition: all 0.3s ease;
            box-shadow: 0 8px 25px rgba(67, 233, 123, 0.3);
        }

        .btn-confirm:hover {
            background: var(--gradient-accent);
            transform: translateY(-3px);
            box-shadow: 0 12px 35px rgba(67, 233, 123, 0.4);
        }

        .btn-back {
            background: transparent;
            border: 2px solid var(--accent-color);
            border-radius: 15px;
            padding: 12px 0;
            font-weight: 600;
            color: var(--accent-color);
            width: 100%;
            text-decoration: none;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            transition: all 0.3s ease;
        }

        .btn-back:hover {
            background: var(--gradient-accent);
            color: white;
            border-color: transparent;
            text-decoration: none;
        }

        .no-hotel {
            text-align: center;
            padding: 40px;
            color: #666;
        }

        .no-hotel i {
            font-size: 4rem;
            color: var(--accent-color);
            margin-bottom: 20px;
            opacity: 0.7;
        }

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

        @media (max-width: 768px) {
            .container {
                padding: 15px;
            }

            .booking-box {
                padding: 25px 20px;
            }

            .booking-title {
                font-size: 1.8rem;
                margin-bottom: 25px;
            }

            .quantity-inputs {
                grid-template-columns: 1fr;
            }

            .floating-icon {
                display: none;
            }
        }

        @media (max-width: 480px) {
            .booking-box {
                padding: 20px 15px;
            }

            .booking-title {
                font-size: 1.6rem;
            }

            .hotel-image {
                max-height: 250px;
            }

            .total-amount {
                font-size: 1.8rem;
            }
        }
    </style>
    <script>
        function updateTotal() {
            let pricePerAdult = parseFloat(document.getElementById("priceAdult").value);
            let pricePerChild = parseFloat(document.getElementById("priceChild").value);
            let qtyAdults = parseInt(document.getElementById("adultQty").value) || 1;
            let qtyChildren = parseInt(document.getElementById("childQty").value) || 0;
            let nights = parseInt(document.getElementById("nights").value) || 1;

            let total = ((qtyAdults * pricePerAdult) + (qtyChildren * pricePerChild)) * nights;
            
            // Fixed: Using HTML entity for proper Rupee symbol display
            document.getElementById("total").innerHTML = "&#8377;" + total.toFixed(2);
        }

        window.onload = function() { 
            updateTotal(); 
        }
    </script>
</head>
<body>

<div class="hotel-hero">
    <!-- Floating Elements -->
    <div class="floating-elements">
        <div class="floating-icon"><i class="fas fa-hotel"></i></div>
        <div class="floating-icon"><i class="fas fa-bed"></i></div>
        <div class="floating-icon"><i class="fas fa-key"></i></div>
        <div class="floating-icon"><i class="fas fa-suitcase"></i></div>
        <div class="floating-icon"><i class="fas fa-map-marker-alt"></i></div>
    </div>
</div>

<div class="container">
    <div class="booking-box">
        <%
            int hotelId = 0;
            String idParam = request.getParameter("id");
            if (idParam != null && !idParam.trim().isEmpty()) {
                try { 
                    hotelId = Integer.parseInt(idParam); 
                } catch (NumberFormatException e) { 
                    hotelId = 0; 
                }
            }

            HotelDao hotelDao = new HotelDao();
            HotelDto hotel = null;

            if (hotelId > 0) {
                hotel = hotelDao.getHotelById(hotelId);
            }
        %>

        <% if (hotel != null) { %>
            
            <h3 class="booking-title">
                <i class="fas fa-hotel"></i>
                Confirm Your Hotel Booking
            </h3>

            <% if (hotel.getImage_url() != null && !hotel.getImage_url().trim().isEmpty()) { %>
                <img src="<%= hotel.getImage_url() %>" alt="Hotel Image" class="hotel-image">
            <% } %>

            <form method="post" action="AddToCartServe">
                <!-- Essential Hidden inputs for the servlet -->
                <input type="hidden" name="itemId" value="<%= hotel.getId() %>">
                <input type="hidden" name="itemName" value="<%= hotel.getHotel_name() %>">
                <input type="hidden" name="price" id="priceAdult" value="<%= hotel.getPrice_per_night() %>">
                <input type="hidden" name="bookingType" value="hotel">
                <input type="hidden" name="location" value="<%= hotel.getLocation() %>">
                <input type="hidden" id="priceChild" value="<%= hotel.getPrice_per_night().multiply(new java.math.BigDecimal("0.7")) %>">

                <!-- Hotel Details Display -->
                <div class="mb-3">
                    <label class="form-label">
                        <i class="fas fa-hotel"></i> Hotel Name
                    </label>
                    <input type="text" class="form-control" value="<%= hotel.getHotel_name() %>" readonly>
                </div>

                <div class="mb-3">
                    <label class="form-label">
                        <i class="fas fa-map-marker-alt"></i> Location
                    </label>
                    <input type="text" class="form-control" value="<%= hotel.getLocation() %>" readonly>
                </div>

                <!-- Guest Information Input -->
                <div class="quantity-inputs">
                    <div class="mb-3">
                        <label class="form-label">
                            <i class="fas fa-user"></i> Adults (Max <%= hotel.getCapacity_adults() %>)
                        </label>
                        <input type="number" id="adultQty" name="quantity" class="form-control quantity-input" 
                               value="1" min="1" max="<%= hotel.getCapacity_adults() %>" onchange="updateTotal()" required>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">
                            <i class="fas fa-child"></i> Children (Max <%= hotel.getCapacity_children() %>)
                        </label>
                        <input type="number" id="childQty" name="childQty" class="form-control quantity-input" 
                               value="0" min="0" max="<%= hotel.getCapacity_children() %>" onchange="updateTotal()">
                    </div>
                </div>

                <div class="mb-3">
                    <label class="form-label">
                        <i class="fas fa-bed"></i> Number of Nights
                    </label>
                    <input type="number" id="nights" name="nights" class="form-control" 
                           value="1" min="1" max="30" onchange="updateTotal()" style="max-width: 150px;" required>
                </div>

                <!-- Total Display -->
                <div class="total-display">
                    <div style="font-size: 1.2rem; color: #2c3e50; margin-bottom: 10px;">Total Amount</div>
                    <div class="total-amount" id="total">&#8377;0.00</div>
                </div>

                <!-- Action Buttons -->
                <div class="text-center">
                    <button type="submit" class="btn-confirm">
                        <i class="fas fa-shopping-cart me-2"></i>
                        Add to Cart
                    </button>
                    <a href="HotelList.jsp" class="btn-back">
                        <i class="fas fa-arrow-left"></i>
                        <span>Back to Hotels</span>
                    </a>
                </div>
            </form>

        <% } else { %>
            
            <div class="no-hotel">
                <i class="fas fa-hotel"></i>
                <h4 class="text-danger">Hotel not found!</h4>
                <p class="text-muted">The requested hotel could not be found. Please try again.</p>
                <a href="HotelList.jsp" class="btn-back mt-3" style="max-width: 200px; margin: 0 auto;">
                    <i class="fas fa-list"></i>
                    Back to Hotels
                </a>
            </div>
            
        <% } %>
    </div>
</div>

</body>
</html>
