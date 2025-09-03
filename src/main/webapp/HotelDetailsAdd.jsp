<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Hotel Details Add - Tripzy</title>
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

    /* Background Hero - Modern Hotel Theme */
    .hotel-hero {
        position: relative;
        height: 100vh;
        background: linear-gradient(rgba(44,62,80,0.4), rgba(44,62,80,0.5)), 
                    url('https://images.unsplash.com/photo-1564501049412-61c2a3083791') no-repeat center center/cover;
        display: flex;
        justify-content: center;
        align-items: center;
        flex-direction: column;
        color: white;
        text-align: center;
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

    .form-container {
        background: rgba(255, 255, 255, 0.96);
        border-radius: 20px;
        box-shadow: 0 20px 50px rgba(0, 0, 0, 0.15);
        padding: 30px;
        width: 100%;
        max-width: 500px;
        margin: auto;
        text-align: center;
        position: relative;
        z-index: 2;
        backdrop-filter: blur(16px);
        border: 1px solid rgba(255, 255, 255, 0.2);
        max-height: 90vh;
        overflow-y: auto;
        transition: all 0.3s ease;
    }

    .form-container:hover {
        box-shadow: 0 25px 60px rgba(0, 0, 0, 0.2);
        transform: translateY(-3px);
    }

    .hotel-icon {
        width: 70px;
        height: 70px;
        background: var(--gradient-success);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto 15px;
        font-size: 2rem;
        color: white;
        box-shadow: 0 8px 25px rgba(67, 233, 123, 0.3);
        transition: all 0.4s ease;
    }

    .hotel-icon:hover {
        transform: scale(1.05);
        box-shadow: 0 12px 35px rgba(67, 233, 123, 0.4);
    }

    .form-container h2 {
        font-size: 1.7rem;
        font-weight: 700;
        margin-bottom: 20px;
        background: var(--gradient-accent);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
    }

    .form-inner {
        text-align: left;
        width: 100%;
    }

    .section-title {
        color: var(--dark-color);
        font-size: 1rem;
        font-weight: 600;
        margin-bottom: 15px;
        margin-top: 20px;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        border-left: 4px solid var(--accent-color);
        padding-left: 10px;
    }

    .form-label {
        font-weight: 600;
        color: var(--dark-color);
        font-size: 0.85rem;
        display: flex;
        align-items: center;
        gap: 6px;
        margin-bottom: 6px;
    }

    .form-label i {
        color: var(--accent-color);
        font-size: 0.8rem;
    }

    .form-control {
        border-radius: 12px;
        padding: 10px 14px;
        border: 1.5px solid #e9ecef;
        font-size: 0.9rem;
        transition: all 0.3s ease;
        background: rgba(255, 255, 255, 0.9);
        margin-bottom: 15px;
    }

    .form-control:focus {
        border-color: var(--accent-color);
        box-shadow: 0 0 0 0.15rem rgba(79, 172, 254, 0.25);
        background: white;
        transform: translateY(-1px);
    }

    .form-control:hover {
        border-color: #c0c4c7;
    }

    /* Two-column form layout */
    .form-row {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 15px;
    }

    .form-row .mb-3 {
        margin-bottom: 1rem;
    }

    /* Star Rating */
    .star-rating {
        direction: rtl;
        font-size: 2.2rem;
        unicode-bidi: bidi-override;
        display: inline-flex;
        gap: 5px;
        margin-bottom: 20px;
    }

    .star-rating input {
        display: none;
    }

    .star-rating label {
        color: #ddd;
        cursor: pointer;
        transition: all 0.3s ease;
    }

    .star-rating input:checked ~ label,
    .star-rating label:hover,
    .star-rating label:hover ~ label {
        color: #f5b301;
        text-shadow: 0 0 10px rgba(245, 179, 1, 0.5);
    }

    .btn-success {
        background: var(--gradient-success);
        border: none;
        border-radius: 25px;
        padding: 12px 0;
        font-weight: 600;
        font-size: 1rem;
        transition: all 0.3s ease;
        box-shadow: 0 8px 25px rgba(67, 233, 123, 0.3);
        position: relative;
        overflow: hidden;
        width: 100%;
        margin: 10px 0;
    }

    .btn-success::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
        transition: left 0.5s;
    }

    .btn-success:hover::before {
        left: 100%;
    }

    .btn-success:hover {
        background: var(--gradient-accent);
        box-shadow: 0 12px 35px rgba(67, 233, 123, 0.4);
        transform: translateY(-3px);
    }

    .btn-secondary {
        background: transparent;
        border: 2px solid var(--accent-color);
        border-radius: 25px;
        padding: 10px 0;
        font-weight: 600;
        font-size: 0.9rem;
        transition: all 0.3s ease;
        width: 100%;
        margin: 5px 0;
        color: var(--accent-color);
        position: relative;
        overflow: hidden;
    }

    .btn-secondary::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(79, 172, 254, 0.1), transparent);
        transition: left 0.5s;
    }

    .btn-secondary:hover::before {
        left: 100%;
    }

    .btn-secondary:hover {
        background: var(--gradient-accent);
        color: white;
        border-color: transparent;
        box-shadow: 0 8px 25px rgba(79, 172, 254, 0.3);
        transform: translateY(-2px);
    }

    /* Custom scrollbar */
    .form-container::-webkit-scrollbar {
        width: 4px;
    }

    .form-container::-webkit-scrollbar-track {
        background: rgba(0,0,0,0.1);
        border-radius: 10px;
    }

    .form-container::-webkit-scrollbar-thumb {
        background: var(--gradient-accent);
        border-radius: 10px;
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        .form-container {
            max-width: 95vw;
            padding: 25px 20px;
            max-height: 95vh;
        }

        .form-container h2 {
            font-size: 1.5rem;
            margin-bottom: 15px;
        }

        .hotel-icon {
            width: 60px;
            height: 60px;
            font-size: 1.8rem;
            margin-bottom: 12px;
        }

        .form-row {
            grid-template-columns: 1fr;
            gap: 0;
        }

        .floating-icon {
            display: none;
        }

        .star-rating {
            font-size: 1.8rem;
        }
    }

    @media (max-width: 480px) {
        .form-container {
            padding: 20px 15px;
        }

        .form-container h2 {
            font-size: 1.3rem;
        }

        .form-control {
            padding: 8px 12px;
            font-size: 0.85rem;
        }

        .star-rating {
            font-size: 1.5rem;
        }
    }

    /* Loading animation */
    .btn-loading {
        pointer-events: none;
        opacity: 0.7;
    }

    .btn-loading::after {
        content: '';
        width: 16px;
        height: 16px;
        border: 2px solid rgba(255,255,255,0.3);
        border-left: 2px solid white;
        border-radius: 50%;
        animation: spin 1s linear infinite;
        margin-left: 8px;
    }

    @keyframes spin {
        0% { transform: rotate(0deg); }
        100% { transform: rotate(360deg); }
    }
</style>
<script type="text/javascript">
window.onload = function() {
    const urlParams = new URLSearchParams(window.location.search);
    if (urlParams.get('success') === '1') {
        alert("Hotel Added successfully!");
    }
}

// Enhanced form submission with loading state
document.addEventListener('DOMContentLoaded', function() {
    const forms = document.querySelectorAll('form');
    
    forms.forEach(form => {
        form.addEventListener('submit', function() {
            const submitBtn = this.querySelector('button[type="submit"]');
            if (submitBtn && submitBtn.textContent.includes('Add Hotel')) {
                submitBtn.classList.add('btn-loading');
                submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Adding Hotel...';
            }
        });
    });
    
    // Add focus effects to form inputs
    const inputs = document.querySelectorAll('.form-control');
    inputs.forEach(input => {
        input.addEventListener('focus', function() {
            this.parentElement.style.transform = 'translateY(-1px)';
        });
        
        input.addEventListener('blur', function() {
            this.parentElement.style.transform = 'translateY(0)';
        });
    });
});
</script>
</head>
<body>

<div class="hotel-hero">
    <!-- Floating Elements -->
    <div class="floating-elements">
        <div class="floating-icon"><i class="fas fa-hotel"></i></div>
        <div class="floating-icon"><i class="fas fa-bed"></i></div>
        <div class="floating-icon"><i class="fas fa-key"></i></div>
        <div class="floating-icon"><i class="fas fa-concierge-bell"></i></div>
        <div class="floating-icon"><i class="fas fa-building"></i></div>
    </div>

    <div class="form-container">
        <div class="hotel-icon">
            <i class="fas fa-hotel"></i>
        </div>
        
        <h2>Add Hotel Details</h2>

        <div class="form-inner">
            <form method="post" action="HotelDetailsAddServe">
                <div class="section-title">
                    <i class="fas fa-info-circle"></i> Hotel Information
                </div>
                
                <div class="mb-3">
                    <label class="form-label">
                        <i class="fas fa-hotel"></i> Hotel Name *
                    </label>
                    <input type="text" name="hotel_name" class="form-control" placeholder="Enter hotel name" required>
                </div>

                <div class="mb-3">
                    <label class="form-label">
                        <i class="fas fa-map-marker-alt"></i> Location *
                    </label>
                    <input type="text" name="location" class="form-control" placeholder="Enter location" required>
                </div>

                <div class="form-row">
                    <div class="mb-3">
                        <label class="form-label">
                            <i class="fas fa-rupee-sign"></i> Price Per Night *
                        </label>
                        <input type="number" name="price_per_night" step="0.01" class="form-control" placeholder="₹0.00" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">
                            <i class="fas fa-phone"></i> Contact Number *
                        </label>
                        <input type="text" name="contact_number" class="form-control" placeholder="Contact number" required>
                    </div>
                </div>
                
                <div class="mb-3">
                    <label class="form-label">
                        <i class="fas fa-envelope"></i> Hotel Email *
                    </label>
                    <input type="email" name="email" class="form-control" placeholder="hotel@example.com" required>
                </div>

                <div class="section-title">
                    <i class="fas fa-users"></i> Capacity
                </div>
                
                <div class="form-row">
                    <div class="mb-3">
                        <label class="form-label">
                            <i class="fas fa-user"></i> Adults Capacity *
                        </label>
                        <input type="number" name="capacity_adults" min="1" class="form-control" placeholder="Adults" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">
                            <i class="fas fa-child"></i> Children Capacity *
                        </label>
                        <input type="number" name="capacity_children" min="0" class="form-control" placeholder="Children" required>
                    </div>
                </div>

                <div class="section-title">
                    <i class="fas fa-image"></i> Hotel Image
                </div>
                
                <div class="mb-3">
                    <label class="form-label">
                        <i class="fas fa-link"></i> Image URL
                    </label>
                    <input type="text" name="image_url1" class="form-control" placeholder="https://example.com/hotel1.jpg">
                </div>

                <div class="section-title">
                    <i class="fas fa-star"></i> Rating
                </div>
                
                <div class="mb-3 text-center">
                    <div class="star-rating">
                        <input type="radio" id="5-stars" name="rating" value="5" required><label for="5-stars">★</label>
                        <input type="radio" id="4-stars" name="rating" value="4"><label for="4-stars">★</label>
                        <input type="radio" id="3-stars" name="rating" value="3"><label for="3-stars">★</label>
                        <input type="radio" id="2-stars" name="rating" value="2"><label for="2-stars">★</label>
                        <input type="radio" id="1-star" name="rating" value="1"><label for="1-star">★</label>
                    </div>
                </div>

                <button type="submit" class="btn btn-success">
                    <i class="fas fa-plus-circle me-2"></i>Add Hotel
                </button>
            </form>
            
            <form action="HotelList.jsp">
                <button type="submit" class="btn btn-secondary">
                    <i class="fas fa-list me-2"></i>Hotel List
                </button>
            </form>
            
            <form action="HotelDetailsDelete.jsp">
                <button type="submit" class="btn btn-secondary">
                    <i class="fas fa-trash-alt me-2"></i>Delete Hotel
                </button>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
</body>
</html>
