<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Tripzy - Add Flight Details</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap" rel="stylesheet">
<style>
:root {
    --primary-color: #ff6b6b;
    --secondary-color: #4ecdc4;
    --accent-color: #45b7d1;
    --gradient-primary: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    --gradient-accent: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
}

body {
    font-family: 'Poppins', sans-serif;
    background: #f8f9fa;
    margin: 0;
    padding: 0;
    height: 100vh;
    overflow: hidden;
}
.flight-hero {
    height: 100vh;
    background: linear-gradient(rgba(44,62,80,0.4),rgba(44,62,80,0.5)), url('https://images.unsplash.com/photo-1436491865332-7a61a109cc05') no-repeat center center/cover;
    display: flex;
    align-items: center;
    justify-content: center;
    position: relative;
    overflow: hidden;
}
.flight-hero::before {
    content: '';
    position: absolute;
    top:0; left:0; width:100%; height:100%;
    background: var(--gradient-primary);
    opacity: 0.15;
    z-index: 1;
}

/* Enhanced floating elements */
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
    top: 12%;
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

.flight-form-card {
    background: rgba(255,255,255,0.96);
    border-radius: 20px;
    box-shadow: 0 15px 40px rgba(0,0,0,0.15);
    padding: 25px 25px 20px 25px;
    width: 100%;
    max-width: 420px;
    margin: auto;
    position: relative;
    z-index: 2;
    text-align: center;
    transition: all 0.3s ease;
    backdrop-filter: blur(16px);
    border: 1px solid rgba(255,255,255,0.2);
    max-height: 90vh;
    overflow-y: auto;
}

.flight-form-card:hover {
    box-shadow: 0 20px 50px rgba(0,0,0,0.2);
    transform: translateY(-3px);
}

.flight-form-card img {
    width: 70px; 
    height: 70px;
    object-fit: cover;
    border-radius: 50%;
    margin-bottom: 8px;
    border: 3px solid var(--secondary-color);
    background: #fff;
    box-shadow: 0 5px 20px rgba(79,172,254,0.2);
}
.flight-form-card h2 {
    font-size: 1.5rem;
    font-weight: 700;
    margin-top: 0;
    margin-bottom: 20px;
    background: var(--gradient-accent);
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
    background-clip: text;
}
.form-label {
    font-weight: 600;
    color: #555;
    font-size: 0.85rem;
    display: flex;
    align-items: center;
    gap: 5px;
    margin-bottom: 5px;
}

.form-label i {
    color: var(--accent-color);
    font-size: 0.8rem;
}

.form-control {
    border-radius: 12px;
    padding: 8px 12px;
    border: 1.5px solid #e9ecef;
    font-size: 0.9rem;
    transition: all 0.3s ease;
    background: rgba(255,255,255,0.9);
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

.btn-theme {
    display: flex;
    align-items: center;
    gap: 6px;
    justify-content: center;
    width: 100%;
    background: var(--gradient-accent);
    color: white;
    border: none;
    border-radius: 25px;
    font-weight: 600;
    font-size: 0.95rem;
    padding: 10px 0;
    margin-top: 15px;
    margin-bottom: 5px;
    transition: all 0.3s ease;
    box-shadow: 0 5px 20px rgba(79,172,254,0.2);
    text-decoration: none;
    position: relative;
    overflow: hidden;
}

.btn-theme::before {
    content: '';
    position: absolute;
    top: 0;
    left: -100%;
    width: 100%;
    height: 100%;
    background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
    transition: left 0.5s;
}

.btn-theme:hover::before {
    left: 100%;
}

.btn-theme:hover {
    background: var(--gradient-primary);
    color: white;
    box-shadow: 0 8px 30px rgba(79,172,254,0.3);
    text-decoration: none;
    transform: translateY(-2px);
}

.mb-3 {
    margin-bottom: 0.8rem;
}

/* Two column layout for compact design */
.form-row {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 15px;
}

.form-row .mb-3 {
    margin-bottom: 0.8rem;
}

/* Custom scrollbar for form card if needed */
.flight-form-card::-webkit-scrollbar {
    width: 4px;
}

.flight-form-card::-webkit-scrollbar-track {
    background: rgba(0,0,0,0.1);
    border-radius: 10px;
}

.flight-form-card::-webkit-scrollbar-thumb {
    background: var(--gradient-accent);
    border-radius: 10px;
}

@media (max-width: 768px) {
    .flight-form-card {
        padding: 20px 15px 15px 15px; 
        max-width: 95vw;
        margin: 10px auto;
        max-height: 95vh;
    }
    .flight-form-card h2 { 
        font-size: 1.3rem; 
        margin-bottom: 15px;
    }
    .btn-theme { 
        font-size: 0.9rem;
        padding: 9px 0;
    }
    .form-control {
        padding: 7px 10px;
        font-size: 0.85rem;
    }
    .form-label {
        font-size: 0.8rem;
    }
    
    .floating-icon {
        display: none;
    }
    
    .form-row {
        grid-template-columns: 1fr;
        gap: 8px;
    }
    
    .mb-3 {
        margin-bottom: 0.6rem;
    }
    
    .flight-form-card img {
        width: 60px;
        height: 60px;
        margin-bottom: 5px;
    }
}

@media (max-width: 480px) {
    .flight-form-card {
        padding: 15px 12px 12px 12px;
    }
    .flight-form-card h2 {
        font-size: 1.2rem;
    }
}

/* Form validation styling */
.form-control:invalid {
    border-color: #dc3545;
}

.form-control:valid {
    border-color: #28a745;
}

/* Loading animation for form submission */
.btn-loading {
    pointer-events: none;
    opacity: 0.7;
}

.btn-loading::after {
    content: '';
    width: 14px;
    height: 14px;
    border: 2px solid rgba(255,255,255,0.3);
    border-left: 2px solid white;
    border-radius: 50%;
    animation: spin 1s linear infinite;
    margin-left: 6px;
}

@keyframes spin {
    0% { transform: rotate(0deg); }
    100% { transform: rotate(360deg); }
}
</style>
<script>
window.onload = function() {
    const urlParams = new URLSearchParams(window.location.search);
    if (urlParams.get('success') === '1') {
        alert("Data Add successfully!");
    }
};

// Enhanced form submission with loading state
document.addEventListener('DOMContentLoaded', function() {
    const form = document.querySelector('form');
    const submitBtn = document.querySelector('.btn-theme');
    
    form.addEventListener('submit', function() {
        submitBtn.classList.add('btn-loading');
        submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Adding...';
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
<div class="flight-hero">
    <!-- Floating Elements -->
    <div class="floating-elements">
        <div class="floating-icon"><i class="fas fa-plane"></i></div>
        <div class="floating-icon"><i class="fas fa-globe-americas"></i></div>
        <div class="floating-icon"><i class="fas fa-map-marked-alt"></i></div>
        <div class="floating-icon"><i class="fas fa-compass"></i></div>
        <div class="floating-icon"><i class="fas fa-suitcase-rolling"></i></div>
        <div class="floating-icon"><i class="fas fa-paper-plane"></i></div>
    </div>
    
    <div class="flight-form-card">
        <img src="https://images.unsplash.com/photo-1436491865332-7a61a109cc05?w=400&h=400&fit=crop&crop=center" alt="Flight Image">
        <h2><i class="fas fa-plane-departure me-2"></i>Add Flight Details</h2>
        <form action="FlightDetailsAddServe" method="post">
            <div class="form-row">
                <div class="mb-3 text-start">
                    <label class="form-label"><i class="fas fa-plane"></i> FLIGHT NAME *</label>
                    <input type="text" class="form-control" name="flight_name" placeholder="Enter flight name" required/>
                </div>
                <div class="mb-3 text-start">
                    <label class="form-label"><i class="fas fa-ticket"></i> FLIGHT NO *</label>
                    <input type="text" class="form-control" name="flight_no" placeholder="Enter flight number" required/>
                </div>
            </div>
            <div class="form-row">
                <div class="mb-3 text-start">
                    <label class="form-label"><i class="fas fa-map-marker-alt"></i> FROM *</label>
                    <input type="text" class="form-control" name="origin" placeholder="Enter origin city/airport" required/>
                </div>
                <div class="mb-3 text-start">
                    <label class="form-label"><i class="fas fa-location-dot"></i> DESTINATION *</label>
                    <input type="text" class="form-control" name="destination" placeholder="Enter destination city/airport" required/>
                </div>
            </div>
            <div class="form-row">
                <div class="mb-3 text-start">
                    <label class="form-label"><i class="fas fa-calendar-alt"></i> FLIGHT DATE *</label>
                    <input type="date" class="form-control" name="flight_date" required/>
                </div>
                <div class="mb-3 text-start">
                    <label class="form-label"><i class="fas fa-clock"></i> TAKEOFF TIME *</label>
                    <input type="time" class="form-control" name="takeoff_time" required/>
                </div>
            </div>
            <div class="mb-3 text-start">
                <label class="form-label"><i class="fas fa-clock"></i> LANDING TIME *</label>
                <input type="time" class="form-control" name="landing_time" required/>
            </div>
            <button type="submit" class="btn-theme"><i class="fas fa-plus"></i> Add Details</button>
        </form>
    </div>
</div>
<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
</body>
</html>
