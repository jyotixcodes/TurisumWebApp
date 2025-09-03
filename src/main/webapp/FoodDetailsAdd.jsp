<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Add Food Item - Tripzy</title>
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
            --gradient-food: linear-gradient(135deg, #ff9966 0%, #ff5722 100%);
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

        /* Background Hero - Food Theme */
        .food-hero {
            position: relative;
            height: 100vh;
            background: linear-gradient(rgba(44,62,80,0.4), rgba(44,62,80,0.5)), 
                        url('https://images.unsplash.com/photo-1555939594-58d7cb561ad1') no-repeat center center/cover;
            display: flex;
            justify-content: center;
            align-items: center;
            flex-direction: column;
            color: white;
            text-align: center;
            overflow: hidden;
        }

        .food-hero::before {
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

        .food-icon {
            width: 70px;
            height: 70px;
            background: var(--gradient-food);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 15px;
            font-size: 2rem;
            color: white;
            box-shadow: 0 8px 25px rgba(255, 153, 102, 0.3);
            transition: all 0.4s ease;
        }

        .food-icon:hover {
            transform: scale(1.05);
            box-shadow: 0 12px 35px rgba(255, 153, 102, 0.4);
        }

        .form-container h2 {
            font-size: 1.8rem;
            font-weight: 700;
            margin-bottom: 25px;
            background: var(--gradient-food);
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

        .form-control, .form-select {
            border-radius: 12px;
            padding: 10px 14px;
            border: 1.5px solid #e9ecef;
            font-size: 0.9rem;
            transition: all 0.3s ease;
            background: rgba(255, 255, 255, 0.9);
            margin-bottom: 15px;
        }

        .form-control:focus, .form-select:focus {
            border-color: var(--accent-color);
            box-shadow: 0 0 0 0.15rem rgba(79, 172, 254, 0.25);
            background: white;
            transform: translateY(-1px);
        }

        .form-control:hover, .form-select:hover {
            border-color: #c0c4c7;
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

            .food-icon {
                width: 60px;
                height: 60px;
                font-size: 1.8rem;
                margin-bottom: 12px;
            }

            .floating-icon {
                display: none;
            }
        }

        @media (max-width: 480px) {
            .form-container {
                padding: 20px 15px;
            }

            .form-container h2 {
                font-size: 1.3rem;
            }

            .form-control, .form-select {
                padding: 8px 12px;
                font-size: 0.85rem;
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
                alert("Food Item Added successfully!");
            }
        }

        // Enhanced form submission with loading state
        document.addEventListener('DOMContentLoaded', function() {
            const form = document.querySelector('form');
            const submitBtn = form.querySelector('button[type="submit"]');
            
            form.addEventListener('submit', function() {
                submitBtn.classList.add('btn-loading');
                submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Adding Food Item...';
            });
            
            // Add focus effects to form inputs
            const inputs = document.querySelectorAll('.form-control, .form-select');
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

<div class="food-hero">
    <!-- Floating Elements -->
    <div class="floating-elements">
        <div class="floating-icon"><i class="fas fa-utensils"></i></div>
        <div class="floating-icon"><i class="fas fa-pizza-slice"></i></div>
        <div class="floating-icon"><i class="fas fa-hamburger"></i></div>
        <div class="floating-icon"><i class="fas fa-coffee"></i></div>
        <div class="floating-icon"><i class="fas fa-ice-cream"></i></div>
    </div>

    <div class="form-container">
        <div class="food-icon">
            <i class="fas fa-plus-circle"></i>
        </div>
        
        <h2>Add Food Item</h2>

        <div class="form-inner">
            <form action="FoodDetailsAddServe" method="post">
                <div class="section-title">
                    <i class="fas fa-info-circle"></i> Food Information
                </div>
                
                <!-- Meal Type -->
                <div class="mb-3">
                    <label for="mealType" class="form-label">
                        <i class="fas fa-clock"></i> Meal Type *
                    </label>
                    <select class="form-select" id="mealType" name="mealType" required>
                        <option value="">Select Meal Type</option>
                        <option value="Breakfast">Breakfast</option>
                        <option value="Lunch">Lunch</option>
                        <option value="Dinner">Dinner</option>
                        <option value="Snacks">Snacks</option>
                        <option value="Beverages">Beverages</option>
                    </select>
                </div>

                <!-- Cuisine Type - Changed to Text Input -->
                <div class="mb-3">
                    <label for="cuisineType" class="form-label">
                        <i class="fas fa-globe"></i> Cuisine Type *
                    </label>
                    <input type="text" class="form-control" id="cuisineType" name="cuisineType" placeholder="Enter cuisine type (e.g., Italian, Chinese, Indian)" required>
                </div>
                
                <!-- Food Type -->
                <div class="mb-3">
                    <label for="foodtype" class="form-label">
                        <i class="fas fa-leaf"></i> Food Type *
                    </label>
                    <select class="form-select" id="foodtype" name="foodType" required>
                        <option value="">Select Food Type</option>
                        <option value="Veg">Vegetarian</option>
                        <option value="Non-Veg">Non-Vegetarian</option>
                        <option value="Vegan">Vegan</option>
                        
                    </select>
                </div>  

                <!-- Food Name -->
                <div class="mb-3">
                    <label for="foodName" class="form-label">
                        <i class="fas fa-utensils"></i> Food Name *
                    </label>
                    <input type="text" class="form-control" id="foodName" name="foodName" placeholder="Enter food name (optional)" maxlength="100">
                </div>
                
                <!-- Price -->
                <div class="mb-3">
                    <label for="price" class="form-label">
                        <i class="fas fa-rupee-sign"></i> Price (₹) *
                    </label>
                    <input type="number" class="form-control" id="price" name="price" placeholder="Enter price" min="0" step="0.01" required>
                </div>

                <button type="submit" class="btn btn-success">
                    <i class="fas fa-plus-circle me-2"></i>Add Food Item
                </button>
            </form>
        </div>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
</body>
</html>
