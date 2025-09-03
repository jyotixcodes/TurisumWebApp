<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Tripzy - Flight Details</title>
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
}
body {
    font-family: 'Poppins', sans-serif;
    margin:0;
    padding:0;
}
.flight-hero {
    min-height: 100vh;
    width: 100%;
    display: flex;
    align-items: center;
    justify-content: center;
    background: linear-gradient(rgba(44,62,80,0.4),rgba(44,62,80,0.5)), url('https://images.unsplash.com/photo-1436491865332-7a61a109cc05') no-repeat center center/cover;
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
.flight-card {
    background: rgba(255,255,255,0.95);
    border-radius: 28px;
    box-shadow: 0 18px 48px rgba(0,0,0,0.15);
    padding: 40px 35px 35px 35px;
    width: 100%;
    max-width: 430px;
    margin: auto;
    position: relative;
    z-index: 2;
    text-align: center;
    transition: box-shadow 0.3s;
    backdrop-filter: blur(15px);
}
.flight-card img {
    width: 110px;
    height: 110px;
    object-fit: cover;
    border-radius: 50%;
    margin-bottom: 15px;
    box-shadow: 0 5px 16px rgba(79,172,254,0.2);
    border: 4px solid var(--secondary-color);
    background: #fff;
}
.flight-card h2 {
    font-size: 2.1rem;
    font-weight: 700;
    color: var(--dark-color);
    margin-bottom: 25px;
    background: var(--gradient-accent);
    background-clip: text;
    -webkit-background-clip: text;
    -webkit-text-fill-color: transparent;
}
.action-btns {
    display: flex;
    flex-direction: column;
    gap: 17px;
    margin-top: 20px;
}
.btn-theme {
    display: flex;
    align-items: center;
    gap: 8px;
    justify-content: center;
    width: 100%;
    background: var(--gradient-accent);
    color: white;
    border: none;
    border-radius: 50px;
    font-weight: 600;
    font-size: 1.08rem;
    padding: 13px 0;
    transition: all 0.3s ease;
    text-decoration: none;
    box-shadow: 0 3px 12px rgba(69,183,209,0.1);
}
.btn-theme:hover {
    background: var(--gradient-secondary);
    color: white;
    box-shadow: 0 8px 25px rgba(79,172,254,0.2);
    text-decoration: none;
    transform: translateY(-3px);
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
    color: rgba(255, 255, 255, 0.08);
    animation: float 8s ease-in-out infinite;
}

.floating-icon:nth-child(1) {
    top: 15%;
    left: 10%;
    animation-delay: 0s;
    font-size: 3rem;
}

.floating-icon:nth-child(2) {
    top: 20%;
    right: 15%;
    animation-delay: 2s;
    font-size: 2.5rem;
}

.floating-icon:nth-child(3) {
    bottom: 25%;
    left: 8%;
    animation-delay: 4s;
    font-size: 2.8rem;
}

.floating-icon:nth-child(4) {
    top: 60%;
    right: 12%;
    animation-delay: 1s;
    font-size: 2.2rem;
}

.floating-icon:nth-child(5) {
    bottom: 15%;
    right: 8%;
    animation-delay: 3s;
    font-size: 2.4rem;
}

@keyframes float {
    0%, 100% {
        transform: translateY(0px);
    }
    50% {
        transform: translateY(-25px);
    }
}

@media (max-width: 600px) {
    .flight-card {
        padding: 25px 12px 15px 12px; 
        max-width: 97vw;
    }
    .flight-card h2 {
        font-size: 1.2rem;
    }
    .btn-theme { font-size:1rem; }
    .flight-card img { width:75px; height:75px;}
    
    .floating-icon {
        display: none;
    }
}
</style>
<script>
window.onload = function() {
    const urlParams = new URLSearchParams(window.location.search);
    if (urlParams.get('success') === '1') {
        alert("Delete completed successfully!");
    }
};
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
    </div>
    
    <div class="flight-card">
        <img src="https://images.unsplash.com/photo-1436491865332-7a61a109cc05?w=400&h=400&fit=crop&crop=center" alt="Flight Icon"/>
        <h2><i class="fas fa-plane-departure me-2"></i>Flight Details</h2>
        <div class="action-btns">
            <form action="FlightDetailsAdd.jsp" method="post">
                <button type="submit" class="btn-theme"><i class="fas fa-plus"></i> Add Flight Details</button>
            </form>
            <form action="FlightDetailsDelete.jsp" method="post">
                <button type="submit" class="btn-theme"><i class="fas fa-trash"></i> Delete Flight Details</button>
            </form>
            <form action="SearchFlight.jsp" method="post">
                <button type="submit" class="btn-theme"><i class="fas fa-search"></i> Search Flight</button>
            </form>
            <form action="FlightList.jsp" method="post">
                <button type="submit" class="btn-theme"><i class="fas fa-list"></i> Flight List</button>
            </form>
        </div>
    </div>
</div>
<!-- Font Awesome needed for icons -->
<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
</body>
</html>
