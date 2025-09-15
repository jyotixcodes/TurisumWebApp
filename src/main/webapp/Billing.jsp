<%@ page import="java.util.*, MASTER.Model.CartItem" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Billing - Tripzy</title>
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
        .billing-hero {
            position: fixed;
            top: 0;
            left: 0;
            height: 100vh;
            width: 100vw;
            background: linear-gradient(rgba(44,62,80,0.3), rgba(44,62,80,0.4)), 
                        url('https://images.unsplash.com/photo-1554224155-8d04cb21cd6c') no-repeat center center/cover;
            z-index: -1;
            overflow: hidden;
        }

        .billing-hero::before {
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

        .billing-container {
            max-width: 850px;
            width: 100%;
            background: rgba(255, 255, 255, 0.96);
            border-radius: 20px;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.15);
            padding: 40px;
            backdrop-filter: blur(16px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            transition: all 0.3s ease;
            animation: fadeInUp 0.8s ease-out;
        }

        .billing-container:hover {
            transform: translateY(-5px);
            box-shadow: 0 25px 60px rgba(0, 0, 0, 0.2);
        }

        .billing-title {
            text-align: center;
            font-size: 2.4rem;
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

        .billing-title i {
            font-size: 2.8rem;
            color: var(--secondary-color);
        }

        .customer-info {
            background: rgba(67, 233, 123, 0.1);
            border: 1px solid rgba(67, 233, 123, 0.3);
            border-radius: 15px;
            padding: 25px;
            margin-bottom: 30px;
        }

        .customer-info h5 {
            color: var(--dark-color);
            font-weight: 700;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .customer-info p {
            font-weight: 500;
            color: var(--dark-color);
            margin-bottom: 12px;
            font-size: 1.05rem;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .customer-info i {
            color: var(--accent-color);
            width: 20px;
            text-align: center;
        }

        .table-container {
            background: rgba(255, 255, 255, 0.9);
            border-radius: 15px;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
            overflow: hidden;
            margin: 25px 0;
        }

        .table {
            margin-bottom: 0;
            font-size: 1rem;
        }

        .table-light {
            background: var(--gradient-success);
            color: white;
        }

        .table-light th {
            border: none;
            padding: 18px 15px;
            font-weight: 600;
            font-size: 1rem;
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

        .table tbody td,
        .table tfoot th {
            padding: 18px 15px;
            vertical-align: middle;
            border-color: rgba(0, 0, 0, 0.05);
            font-size: 1rem;
        }

        .table tfoot th {
            background: rgba(67, 233, 123, 0.15);
            font-weight: 700;
            color: var(--dark-color);
            font-size: 1.2rem;
        }

        .booking-type {
            background: var(--gradient-accent);
            color: white;
            padding: 4px 12px;
            border-radius: 15px;
            font-weight: 600;
            font-size: 0.9rem;
            display: inline-block;
            text-transform: capitalize;
        }

        .price-display {
            font-weight: 700;
            color: var(--secondary-color);
            font-size: 1.1rem;
        }

        .action-buttons {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-top: 35px;
            flex-wrap: wrap;
        }

        .btn-action {
            padding: 15px 35px;
            font-weight: 700;
            font-size: 1.15rem;
            border-radius: 15px;
            border: none;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
            display: flex;
            align-items: center;
            gap: 12px;
            text-decoration: none;
            min-width: 200px;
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

        .alert {
            border-radius: 15px;
            padding: 25px;
            text-align: center;
            font-weight: 500;
            border: none;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
            font-size: 1.1rem;
        }

        .alert-warning {
            background: linear-gradient(135deg, #fff3cd 0%, #ffeaa7 100%);
            color: #856404;
            border-left: 4px solid #ffc107;
        }

        .billing-summary {
            background: rgba(79, 172, 254, 0.1);
            border: 1px solid rgba(79, 172, 254, 0.3);
            border-radius: 15px;
            padding: 25px;
            margin: 25px 0;
        }

        .billing-summary h5 {
            color: var(--accent-color);
            font-weight: 700;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .total-amount {
            background: rgba(67, 233, 123, 0.1);
            border: 1px solid rgba(67, 233, 123, 0.3);
            border-radius: 15px;
            padding: 20px;
            text-align: center;
            margin: 25px 0;
        }

        .total-amount .label {
            font-size: 1.2rem;
            color: var(--dark-color);
            font-weight: 500;
            margin-bottom: 8px;
        }

        .total-amount .amount {
            font-size: 2.2rem;
            font-weight: 700;
            color: var(--secondary-color);
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.1);
        }

        /* Loading Animation */
        .btn-loading {
            pointer-events: none;
            opacity: 0.8;
        }

        .btn-loading .spinner {
            width: 20px;
            height: 20px;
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
            .container {
                padding: 15px;
            }

            .billing-container {
                padding: 25px 20px;
            }

            .billing-title {
                font-size: 2rem;
                margin-bottom: 25px;
            }

            .floating-icon {
                display: none;
            }

            .action-buttons {
                flex-direction: column;
            }

            .btn-action {
                min-width: auto;
                width: 100%;
            }
        }

        @media (max-width: 576px) {
            .billing-container {
                padding: 20px 15px;
            }

            .billing-title {
                font-size: 1.7rem;
            }

            .table {
                font-size: 0.85rem;
            }

            .table-light th,
            .table tbody td,
            .table tfoot th {
                padding: 12px 10px;
            }

            .btn-action {
                font-size: 1rem;
                padding: 12px 25px;
            }
        }
    </style>
</head>
<body>

<div class="billing-hero">
    <!-- Floating Elements -->
    <div class="floating-elements">
        <div class="floating-icon"><i class="fas fa-file-invoice"></i></div>
        <div class="floating-icon"><i class="fas fa-receipt"></i></div>
        <div class="floating-icon"><i class="fas fa-calculator"></i></div>
        <div class="floating-icon"><i class="fas fa-print"></i></div>
        <div class="floating-icon"><i class="fas fa-check-circle"></i></div>
    </div>
</div>

<div class="container">
    <div class="billing-container">
        <h2 class="billing-title">
            <i class="fas fa-file-invoice-dollar"></i>
            Billing Summary
        </h2>

        <%
            List<CartItem> cartData = (List<CartItem>) session.getAttribute("cartData");
            Integer bookingItemsObj = (Integer) session.getAttribute("bookingItems");
            int bookingItems = (bookingItemsObj != null) ? bookingItemsObj : 0;
            String customerName = (String) session.getAttribute("customerName");
            String email = (String) session.getAttribute("email");
            String phone = (String) session.getAttribute("phone");
            Double totalAmountObj = (Double) session.getAttribute("totalAmount");
            double totalAmount = (totalAmountObj != null) ? totalAmountObj : 0.0;
        %>

        <% if (cartData == null || cartData.isEmpty()) { %>
            <div class="alert alert-warning">
                <i class="fas fa-exclamation-triangle"></i>
                No items found for billing! Please add items to your cart first.
            </div>
        <% } else { %>

            <div class="customer-info">
                <h5><i class="fas fa-user-circle"></i> Customer Information</h5>
                <p><i class="fas fa-user"></i><strong>Customer:</strong> <%= customerName != null ? customerName : "N/A" %></p>
                <p><i class="fas fa-envelope"></i><strong>Email:</strong> <%= email != null ? email : "N/A" %></p>
                <p><i class="fas fa-phone"></i><strong>Phone:</strong> <%= phone != null ? phone : "N/A" %></p>
                <p><i class="fas fa-list"></i><strong>Total Items:</strong> <%= bookingItems %></p>
                <p><i class="fas fa-calendar-alt"></i><strong>Billing Date:</strong> <%= new java.util.Date() %></p>
            </div>

            <div class="billing-summary">
                <h5><i class="fas fa-clipboard-list"></i> Booking Details</h5>
            </div>

            <div class="table-container">
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead class="table-light text-center">
                            <tr>
                                <th><i class="fas fa-tag me-2"></i>Item</th>
                                <th><i class="fas fa-layer-group me-2"></i>Type</th>
                                <th><i class="fas fa-users me-2"></i>Quantity</th>
                                <th><i class="fas fa-rupee-sign me-2"></i>Total</th>
                            </tr>
                        </thead>
                        <tbody>
                        <% for (CartItem item : cartData) { %>
                            <tr>
                                <td><%= item.getItemName() %></td>
                                <td>
                                    <span class="booking-type"><%= item.getBookingType() %></span>
                                </td>
                                <td class="text-center"><%= item.getQuantity() %></td>
                                <td class="price-display">₹ <%= String.format("%.2f", item.getTotalPrice()) %></td>
                            </tr>
                        <% } %>
                        </tbody>
                        <tfoot>
                            <tr>
                                <th colspan="3" class="text-end">Grand Total</th>
                                <th class="price-display">₹ <%= String.format("%.2f", totalAmount) %></th>
                            </tr>
                        </tfoot>
                    </table>
                </div>
            </div>

            <div class="total-amount">
                <div class="label">Final Amount to Pay</div>
                <div class="amount">₹ <%= String.format("%.2f", totalAmount) %></div>
            </div>

            <div class="action-buttons">
                <form action="BillingServe" method="post" style="display: inline;">
                    <input type="hidden" name="totalAmount" value="<%= totalAmount %>">
                    <button type="submit" class="btn-action btn-confirm" id="confirmBtn">
                        <i class="fas fa-file-invoice"></i>
                        <span>Generate Bill</span>
                    </button>
                </form>
                <a href="Client.jsp" class="btn-action btn-home">
                    <i class="fas fa-home"></i>
                    <span>Back to Home</span>
                </a>
            </div>

        <% } %>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
<script>
// Add loading states to buttons
document.addEventListener('DOMContentLoaded', function() {
    const confirmBtn = document.getElementById('confirmBtn');
    
    if (confirmBtn) {
        confirmBtn.closest('form').addEventListener('submit', function() {
            confirmBtn.classList.add('btn-loading');
            confirmBtn.innerHTML = '<div class="spinner"></div><span>Generating Bill...</span>';
        });
    }
    
    // Add confirmation dialog
    if (confirmBtn) {
        confirmBtn.addEventListener('click', function(e) {
            if (!confirm('Generate the final bill? This will complete your booking process.')) {
                e.preventDefault();
            }
        });
    }
});
</script>

</body>
</html>
