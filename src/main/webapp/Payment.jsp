<%@ page import="java.util.*, MASTER.Model.CartItem" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Payment - Tripzy</title>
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
        .payment-hero {
            position: fixed;
            top: 0;
            left: 0;
            height: 100vh;
            width: 100vw;
            background: linear-gradient(rgba(44,62,80,0.3), rgba(44,62,80,0.4)), 
                        url('https://images.unsplash.com/photo-1556742049-0cfed4f6a45d') no-repeat center center/cover;
            z-index: -1;
            overflow: hidden;
        }

        .payment-hero::before {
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

        .payment-container {
            max-width: 750px;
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

        .payment-container:hover {
            transform: translateY(-5px);
            box-shadow: 0 25px 60px rgba(0, 0, 0, 0.2);
        }

        .payment-title {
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

        .payment-title i {
            font-size: 2.5rem;
            color: var(--secondary-color);
        }

        .customer-info {
            background: rgba(67, 233, 123, 0.1);
            border: 1px solid rgba(67, 233, 123, 0.3);
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 25px;
        }

        .customer-info p {
            font-weight: 500;
            color: var(--dark-color);
            margin-bottom: 8px;
            font-size: 1rem;
            display: flex;
            align-items: center;
            gap: 10px;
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

        .table tbody td,
        .table tfoot th {
            padding: 15px 12px;
            vertical-align: middle;
            border-color: rgba(0, 0, 0, 0.05);
        }

        .table tfoot th {
            background: rgba(67, 233, 123, 0.1);
            font-weight: 700;
            color: var(--dark-color);
            font-size: 1.1rem;
        }

        .payment-methods {
            background: rgba(79, 172, 254, 0.1);
            border: 1px solid rgba(79, 172, 254, 0.3);
            border-radius: 15px;
            padding: 25px;
            margin: 25px 0;
            text-align: center;
        }

        .payment-methods .form-label {
            font-weight: 700;
            color: var(--dark-color);
            font-size: 1.2rem;
            margin-bottom: 20px;
            display: block;
        }

        .payment-methods .form-check {
            margin: 0 15px;
        }

        .payment-methods .form-check-input {
            transform: scale(1.3);
            margin-right: 8px;
        }

        .payment-methods .form-check-label {
            font-weight: 600;
            color: var(--dark-color);
            font-size: 1rem;
            cursor: pointer;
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

        .btn-pay {
            background: var(--gradient-success);
            border: none;
            border-radius: 15px;
            padding: 18px 0;
            font-weight: 700;
            font-size: 1.3rem;
            transition: all 0.3s ease;
            box-shadow: 0 8px 25px rgba(67, 233, 123, 0.3);
            position: relative;
            overflow: hidden;
            width: 100%;
            margin-top: 25px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 12px;
        }

        .btn-pay::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: left 0.5s;
        }

        .btn-pay:hover::before {
            left: 100%;
        }

        .btn-pay:hover {
            background: var(--gradient-accent);
            box-shadow: 0 12px 35px rgba(67, 233, 123, 0.4);
            transform: translateY(-3px);
            color: white;
        }

        .btn-pay i {
            font-size: 1.4rem;
        }

        .alert {
            border-radius: 15px;
            padding: 20px;
            text-align: center;
            font-weight: 500;
            border: none;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .alert-warning {
            background: linear-gradient(135deg, #fff3cd 0%, #ffeaa7 100%);
            color: #856404;
            border-left: 4px solid #ffc107;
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

            .payment-container {
                padding: 25px 20px;
            }

            .payment-title {
                font-size: 1.8rem;
                margin-bottom: 25px;
            }

            .floating-icon {
                display: none;
            }

            .payment-methods .form-check {
                margin: 10px 0;
                display: block;
                text-align: left;
            }
        }

        @media (max-width: 576px) {
            .payment-container {
                padding: 20px 15px;
            }

            .payment-title {
                font-size: 1.6rem;
            }

            .table {
                font-size: 0.8rem;
            }

            .table-dark th,
            .table tbody td,
            .table tfoot th {
                padding: 10px 8px;
            }

            .btn-pay {
                font-size: 1.1rem;
                padding: 15px 0;
            }
        }
    </style>
</head>
<body>

<div class="payment-hero">
    <!-- Floating Elements -->
    <div class="floating-elements">
        <div class="floating-icon"><i class="fas fa-credit-card"></i></div>
        <div class="floating-icon"><i class="fas fa-mobile-alt"></i></div>
        <div class="floating-icon"><i class="fas fa-shield-alt"></i></div>
        <div class="floating-icon"><i class="fas fa-lock"></i></div>
        <div class="floating-icon"><i class="fas fa-wallet"></i></div>
    </div>
</div>

<div class="container">
    <div class="payment-container">
        <h2 class="payment-title">
            <i class="fas fa-credit-card"></i>
            Complete Your Payment
        </h2>

        <%
            List<CartItem> cartData = (List<CartItem>) session.getAttribute("cartData");
            Integer bookingItemsObj = (Integer) session.getAttribute("bookingItems");
            int bookingItems = (bookingItemsObj != null) ? bookingItemsObj : 0;
        %>

        <% if (cartData == null || cartData.isEmpty()) { %>
            <div class="alert alert-warning">
                <i class="fas fa-exclamation-triangle"></i>
                No items to pay for! Please add items to your cart first.
            </div>
        <% } else { %>

            <div class="customer-info">
                <p><i class="fas fa-user"></i><strong>Customer:</strong> ${sessionScope.customerName}</p>
                <p><i class="fas fa-envelope"></i><strong>Email:</strong> ${sessionScope.email}</p>
                <p><i class="fas fa-phone"></i><strong>Phone:</strong> ${sessionScope.phone}</p>
                <p><i class="fas fa-list"></i><strong>Total Items:</strong> <%= bookingItems %></p>
                <p><i class="fas fa-rupee-sign"></i><strong>Total Amount:</strong> ₹ ${sessionScope.totalAmount}</p>
            </div>

            <div class="table-container">
                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead class="table-dark text-center">
                            <tr>
                                <th><i class="fas fa-tag me-2"></i>Item</th>
                                <th><i class="fas fa-layer-group me-2"></i>Type</th>
                                <th><i class="fas fa-users me-2"></i>Qty</th>
                                <th><i class="fas fa-rupee-sign me-2"></i>Total</th>
                            </tr>
                        </thead>
                        <tbody>
                        <% for (CartItem item : cartData) { %>
                            <tr>
                                <td><%= item.getItemName() %></td>
                                <td>
                                    <span style="text-transform: capitalize; font-weight: 600; color: var(--accent-color);">
                                        <%= item.getBookingType() %>
                                    </span>
                                </td>
                                <td class="text-center"><%= item.getQuantity() %></td>
                                <td style="font-weight: 600; color: var(--secondary-color);">
                                    ₹ <%= String.format("%.2f", item.getTotalPrice()) %>
                                </td>
                            </tr>
                        <% } %>
                        </tbody>
                        <tfoot>
                            <tr>
                                <th colspan="3" class="text-end">Grand Total</th>
                                <th>₹ ${sessionScope.totalAmount}</th>
                            </tr>
                        </tfoot>
                    </table>
                </div>
            </div>

            <form id="paymentForm" action="PaymentServe" method="post">
                <div class="payment-methods">
                    <label class="form-label">Choose Payment Method:</label>
                    <div class="d-flex justify-content-center flex-wrap">
                        <div class="form-check form-check-inline">
                            <input class="form-check-input" type="radio" name="paymentMethod" id="cardOption" value="card" checked>
                            <label class="form-check-label" for="cardOption">
                                <i class="fas fa-credit-card me-2"></i>Credit/Debit Card
                            </label>
                        </div>
                        <div class="form-check form-check-inline">
                            <input class="form-check-input" type="radio" name="paymentMethod" id="upiOption" value="upi">
                            <label class="form-check-label" for="upiOption">
                                <i class="fas fa-mobile-alt me-2"></i>UPI
                            </label>
                        </div>
                        <div class="form-check form-check-inline">
                            <input class="form-check-input" type="radio" name="paymentMethod" id="cashOption" value="cash">
                            <label class="form-check-label" for="cashOption">
                                <i class="fas fa-money-bill-wave me-2"></i>Cash
                            </label>
                        </div>
                    </div>
                </div>

                <!-- Card Payment Fields -->
                <div id="cardFields">
                    <div class="mb-3">
                        <label for="cardNumber" class="form-label">
                            <i class="fas fa-credit-card"></i> Card Number
                        </label>
                        <input type="text" class="form-control" name="cardNumber" id="cardNumber" 
                               placeholder="1234 5678 9012 3456" maxlength="19">
                    </div>
                    <div class="row">
                        <div class="col-md-6">
                            <div class="mb-3">
                                <label for="expiry" class="form-label">
                                    <i class="fas fa-calendar-alt"></i> Expiry Date
                                </label>
                                <input type="text" class="form-control" name="expiry" id="expiry" 
                                       placeholder="MM/YY" maxlength="5">
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="mb-3">
                                <label for="cvv" class="form-label">
                                    <i class="fas fa-lock"></i> CVV
                                </label>
                                <input type="password" class="form-control" name="cvv" id="cvv" 
                                       placeholder="123" maxlength="4">
                            </div>
                        </div>
                    </div>
                </div>

                <!-- UPI Payment Field -->
                <div id="upiFields" style="display:none;">
                    <div class="mb-3">
                        <label for="upiId" class="form-label">
                            <i class="fas fa-mobile-alt"></i> UPI ID
                        </label>
                        <input type="text" class="form-control" name="upiId" id="upiId" 
                               placeholder="yourname@upi">
                    </div>
                </div>

                <button type="submit" class="btn-pay" id="payBtn">
                    <i class="fas fa-lock"></i>
                    <span>Secure Pay ₹ ${sessionScope.totalAmount}</span>
                </button>
            </form>
        <% } %>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
<script>
    const cardOption = document.getElementById('cardOption');
    const upiOption = document.getElementById('upiOption');
    const cashOption = document.getElementById('cashOption');
    const cardFields = document.getElementById('cardFields');
    const upiFields = document.getElementById('upiFields');
    const paymentForm = document.getElementById('paymentForm');
    const payBtn = document.getElementById('payBtn');

    // Payment method toggle
    cardOption.addEventListener('change', togglePaymentFields);
    upiOption.addEventListener('change', togglePaymentFields);
    cashOption.addEventListener('change', togglePaymentFields);

    function togglePaymentFields() {
        if(cardOption.checked) {
            cardFields.style.display = 'block';
            upiFields.style.display = 'none';
        } else if(upiOption.checked) {
            cardFields.style.display = 'none';
            upiFields.style.display = 'block';
        } else if(cashOption.checked) {
            cardFields.style.display = 'none';
            upiFields.style.display = 'none';
        }
    }

    // Form submission handling
    paymentForm.addEventListener('submit', function(e) {
        if(cashOption.checked) {
            e.preventDefault();
            payBtn.classList.add('btn-loading');
            payBtn.innerHTML = '<div class="spinner"></div><span>Redirecting...</span>';
            setTimeout(() => {
                window.location.href = "Billing.jsp";
            }, 1000);
        } else {
            // Add loading state for card/UPI payments
            payBtn.classList.add('btn-loading');
            payBtn.innerHTML = '<div class="spinner"></div><span>Processing Payment...</span>';
        }
    });

    // Card number formatting
    const cardNumberInput = document.getElementById('cardNumber');
    if (cardNumberInput) {
        cardNumberInput.addEventListener('input', function(e) {
            let value = e.target.value.replace(/\s+/g, '').replace(/[^0-9]/gi, '');
            let formattedValue = value.match(/.{1,4}/g)?.join(' ') || value;
            e.target.value = formattedValue;
        });
    }

    // Expiry date formatting
    const expiryInput = document.getElementById('expiry');
    if (expiryInput) {
        expiryInput.addEventListener('input', function(e) {
            let value = e.target.value.replace(/\D/g, '');
            if (value.length >= 2) {
                value = value.substring(0, 2) + '/' + value.substring(2, 4);
            }
            e.target.value = value;
        });
    }
</script>

</body>
</html>
