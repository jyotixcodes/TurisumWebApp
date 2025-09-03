<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Delete Food Item - Tripzy</title>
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
            background: #f8f9fa;
            height: 100vh;
        }

        /* Background Hero - Food Theme */
        .food-hero {
            position: fixed;
            top: 0;
            left: 0;
            height: 100vh;
            width: 100vw;
            background: linear-gradient(rgba(44,62,80,0.4), rgba(44,62,80,0.5)), 
                        url('https://images.unsplash.com/photo-1555939594-58d7cb561ad1') no-repeat center center/cover;
            z-index: -1;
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

        .floating-icon:nth-child(6) {
            top: 45%;
            left: 6%;
            animation-delay: 5s;
            font-size: 1.9rem;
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

        .form-container {
            max-width: 600px;
            width: 100%;
            margin: 0 auto;
        }

        .food-card {
            background: rgba(255, 255, 255, 0.96);
            border-radius: 20px;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.15);
            padding: 0;
            backdrop-filter: blur(16px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            transition: all 0.3s ease;
            animation: fadeInUp 0.8s ease-out;
            overflow: hidden;
        }

        .food-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 25px 60px rgba(0, 0, 0, 0.2);
        }

        .card-header {
            background: var(--gradient-danger);
            color: white;
            padding: 25px 30px;
            border-bottom: none;
            text-align: center;
            border-radius: 20px 20px 0 0;
            position: relative;
            overflow: hidden;
        }

        .card-header::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: left 0.5s;
        }

        .card-header:hover::before {
            left: 100%;
        }

        .card-header h4 {
            margin: 0;
            font-size: 1.8rem;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.3);
        }

        .card-header i {
            font-size: 2rem;
        }

        .card-body {
            padding: 35px;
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

        .form-control,
        .form-select {
            border-radius: 12px;
            padding: 14px 16px;
            border: 2px solid #e9ecef;
            font-size: 0.95rem;
            transition: all 0.3s ease;
            background: rgba(255, 255, 255, 0.9);
            margin-bottom: 20px;
            font-family: 'Poppins', sans-serif;
        }

        .form-control:focus,
        .form-select:focus {
            border-color: var(--accent-color);
            box-shadow: 0 0 0 0.15rem rgba(79, 172, 254, 0.25);
            background: white;
            transform: translateY(-1px);
            outline: none;
        }

        .form-control:hover,
        .form-select:hover {
            border-color: #c0c4c7;
            background: white;
        }

        .form-select option {
            padding: 10px;
            background: white;
            color: var(--dark-color);
        }

        .btn-delete {
            background: var(--gradient-danger);
            border: none;
            border-radius: 15px;
            padding: 15px 0;
            font-weight: 700;
            font-size: 1.1rem;
            transition: all 0.3s ease;
            box-shadow: 0 8px 25px rgba(255, 65, 108, 0.3);
            position: relative;
            overflow: hidden;
            width: 100%;
            margin-top: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .btn-delete::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
            transition: left 0.5s;
        }

        .btn-delete:hover::before {
            left: 100%;
        }

        .btn-delete:hover {
            background: var(--gradient-secondary);
            box-shadow: 0 12px 35px rgba(255, 65, 108, 0.4);
            transform: translateY(-3px);
            color: white;
        }

        .btn-delete i {
            font-size: 1.2rem;
        }

        /* Input Group Enhancement */
        .input-group {
            margin-bottom: 20px;
        }

        .input-group:focus-within .form-label {
            color: var(--accent-color);
            transform: translateY(-2px);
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
            .container {
                padding: 15px;
            }

            .card-header {
                padding: 20px 25px;
            }

            .card-header h4 {
                font-size: 1.5rem;
            }

            .card-body {
                padding: 25px 20px;
            }

            .floating-icon {
                display: none;
            }

            .form-control,
            .form-select {
                padding: 12px 14px;
                font-size: 0.9rem;
            }
        }

        @media (max-width: 480px) {
            .container {
                padding: 10px;
            }

            .card-header {
                padding: 15px 20px;
            }

            .card-header h4 {
                font-size: 1.3rem;
            }

            .card-body {
                padding: 20px 15px;
            }

            .form-control,
            .form-select {
                padding: 10px 12px;
                font-size: 0.85rem;
            }

            .btn-delete {
                font-size: 1rem;
                padding: 12px 0;
            }
        }

        /* Custom Select Styling */
        .form-select {
            background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3e%3cpath fill='none' stroke='%2345b7d1' stroke-linecap='round' stroke-linejoin='round' stroke-width='2' d='m1 6 7 7 7-7'/%3e%3c/svg%3e");
            background-repeat: no-repeat;
            background-position: right 0.75rem center;
            background-size: 16px 12px;
        }

        /* Alert Styling */
        .alert {
            border-radius: 15px;
            padding: 15px 20px;
            border: none;
            margin-bottom: 20px;
        }

        .alert-danger {
            background: linear-gradient(135deg, #f8d7da 0%, #f5c6cb 100%);
            color: #721c24;
            border-left: 4px solid #dc3545;
        }
    </style>
</head>
<body>

<div class="food-hero">
    <!-- Floating Elements - Food Theme -->
    <div class="floating-elements">
        <div class="floating-icon"><i class="fas fa-utensils"></i></div>
        <div class="floating-icon"><i class="fas fa-pizza-slice"></i></div>
        <div class="floating-icon"><i class="fas fa-hamburger"></i></div>
        <div class="floating-icon"><i class="fas fa-coffee"></i></div>
        <div class="floating-icon"><i class="fas fa-cookie-bite"></i></div>
        <div class="floating-icon"><i class="fas fa-ice-cream"></i></div>
    </div>
</div>

<div class="container">
    <div class="form-container">
        <div class="food-card">
            <div class="card-header">
                <h4><i class="fas fa-trash-alt"></i> Delete Food Item</h4>
            </div>
            <div class="card-body">
                <form action="FoodDeleteServe" method="post" id="deleteForm">

                    <!-- Meal Type -->
                    <div class="input-group">
                        <label for="mealType" class="form-label">
                            <i class="fas fa-sun"></i> Meal Type
                        </label>
                        <select name="meal_type" id="mealType" class="form-select" required>
                            <option value="">-- Select Meal Type --</option>
                            <option value="Breakfast">🌅 Breakfast</option>
                            <option value="Lunch">☀️ Lunch</option>
                            <option value="Dinner">🌙 Dinner</option>
                        </select>
                    </div>

                    <!-- Cuisine Type -->
                    <div class="input-group">
                        <label for="cuisineType" class="form-label">
                            <i class="fas fa-globe-asia"></i> Cuisine Type
                        </label>
                        <select name="cuisine_type" id="cuisineType" class="form-select" required>
                            <option value="">-- Select Cuisine --</option>
                            <option value="Indian">🇮🇳 Indian</option>
                            <option value="Chinese">🇨🇳 Chinese</option>
                            <option value="Italian">🇮🇹 Italian</option>
                            <option value="Mexican">🇲🇽 Mexican</option>
                            <option value="French">🇫🇷 French</option>
                        </select>
                    </div>

                    <!-- Price -->
                    <div class="input-group">
                        <label for="price" class="form-label">
                            <i class="fas fa-rupee-sign"></i> Price Range
                        </label>
                        <input type="number" 
                               step="0.01" 
                               class="form-control" 
                               id="price" 
                               name="price" 
                               placeholder="Enter price to filter (optional)"
                               min="0">
                    </div>

                    <!-- Food Type -->
                    <div class="input-group">
                        <label for="foodType" class="form-label">
                            <i class="fas fa-leaf"></i> Food Type
                        </label>
                        <select name="food_type" id="foodType" class="form-select" required>
                            <option value="">-- Select Food Type --</option>
                            <option value="Veg">🥬 Vegetarian</option>
                            <option value="Non-Veg">🍖 Non-Vegetarian</option>
                        </select>
                    </div>

                    <button type="submit" class="btn-delete" id="deleteBtn">
                        <i class="fas fa-trash-alt"></i>
                        <span>Delete Food Item</span>
                    </button>
                </form>

            </div>
        </div>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
<script>
// Enhanced form submission with loading state
document.addEventListener('DOMContentLoaded', function() {
    const form = document.getElementById('deleteForm');
    const deleteBtn = document.getElementById('deleteBtn');
    
    form.addEventListener('submit', function(e) {
        // Add confirmation dialog
        if (!confirm('Are you sure you want to delete this food item? This action cannot be undone.')) {
            e.preventDefault();
            return;
        }
        
        // Add loading state
        deleteBtn.classList.add('btn-loading');
        deleteBtn.innerHTML = '<div class="spinner"></div><span>Deleting...</span>';
    });
    
    // Add focus effects to form inputs
    const inputs = document.querySelectorAll('.form-control, .form-select');
    inputs.forEach(input => {
        input.addEventListener('focus', function() {
            this.closest('.input-group').style.transform = 'translateY(-1px)';
        });
        
        input.addEventListener('blur', function() {
            this.closest('.input-group').style.transform = 'translateY(0)';
        });
    });
    
    // Add ripple effect to delete button
    deleteBtn.addEventListener('click', function(e) {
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
        `;
        
        this.style.position = 'relative';
        this.style.overflow = 'hidden';
        this.appendChild(ripple);
        
        setTimeout(() => ripple.remove(), 600);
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

</body>
</html>
