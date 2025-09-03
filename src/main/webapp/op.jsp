<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Tripzy - Your Travel Companion</title>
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

    body {
        margin: 0;
        padding: 0;
        font-family: 'Poppins', sans-serif;
        line-height: 1.6;
    }

    /* Navbar Enhanced */
    .navbar {
        background: rgba(44, 62, 80, 0.95) !important;
        backdrop-filter: blur(10px);
        box-shadow: 0 2px 20px rgba(0,0,0,0.1);
        padding: 15px 0;
        transition: all 0.3s ease;
    }
    .navbar.scrolled {
        background: rgba(44, 62, 80, 0.98) !important;
        padding: 10px 0;
    }
    .navbar-brand {
        color: #fff !important;
        font-weight: 700;
        font-size: 2rem;
        background: var(--gradient-secondary);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
    }
    .navbar-nav .nav-link {
        color: rgba(255,255,255,0.9) !important;
        margin: 0 15px;
        font-weight: 500;
        position: relative;
        transition: all 0.3s ease;
    }
    .navbar-nav .nav-link:hover {
        color: #4ecdc4 !important;
        transform: translateY(-2px);
    }
    .navbar-nav .nav-link::after {
        content: '';
        position: absolute;
        width: 0;
        height: 2px;
        bottom: -5px;
        left: 50%;
        background: var(--gradient-accent);
        transition: all 0.3s ease;
        transform: translateX(-50%);
    }
    .navbar-nav .nav-link:hover::after {
        width: 100%;
    }

    /* Hero Section Enhanced */
    .hero {
        position: relative;
        height: 100vh;
        background: linear-gradient(rgba(0,0,0,0.4), rgba(0,0,0,0.4)), 
                    url('https://images.unsplash.com/photo-1507525428034-b723cf961d3e') no-repeat center center/cover;
        display: flex;
        justify-content: center;
        align-items: center;
        flex-direction: column;
        color: white;
        text-align: center;
        overflow: hidden;
    }
    .hero::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: var(--gradient-primary);
        opacity: 0.3;
        z-index: 1;
    }
    .hero-content {
        z-index: 2;
        animation: fadeInUp 1s ease-out;
    }
    .hero h1 {
        font-size: 4rem;
        font-weight: 700;
        margin-bottom: 20px;
        text-shadow: 2px 2px 4px rgba(0,0,0,0.5);
    }
    .hero p {
        font-size: 1.5rem;
        margin-bottom: 30px;
        font-weight: 300;
    }
    .hero .btn {
        padding: 15px 40px;
        background: var(--gradient-secondary);
        color: white;
        font-weight: 600;
        border: none;
        border-radius: 50px;
        font-size: 1.1rem;
        transition: all 0.3s ease;
        box-shadow: 0 10px 30px rgba(245, 87, 108, 0.3);
    }
    .hero .btn:hover {
        transform: translateY(-3px);
        box-shadow: 0 15px 40px rgba(245, 87, 108, 0.4);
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

    /* Section Title Enhanced */
    .section-title {
        text-align: center;
        margin: 80px 0 50px 0;
        font-size: 2.5rem;
        font-weight: 700;
        position: relative;
        color: var(--dark-color);
    }
    .section-title::after {
        content: '';
        position: absolute;
        bottom: -15px;
        left: 50%;
        transform: translateX(-50%);
        width: 100px;
        height: 4px;
        background: var(--gradient-accent);
        border-radius: 2px;
    }

    /* Card Enhanced */
    .card {
        border: none;
        border-radius: 20px;
        overflow: hidden;
        transition: all 0.4s ease;
        box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        position: relative;
    }
    .card:hover {
        transform: translateY(-15px);
        box-shadow: 0 20px 50px rgba(0,0,0,0.2);
    }
    .card-img-top {
        height: 250px;
        object-fit: cover;
        transition: all 0.4s ease;
    }
    .card:hover .card-img-top {
        transform: scale(1.1);
    }
    .card-body {
        padding: 25px;
        position: relative;
    }
    .card-title {
        font-weight: 600;
        font-size: 1.3rem;
        color: var(--dark-color);
        margin-bottom: 15px;
    }
    .card-text {
        color: #666;
        font-size: 0.95rem;
        margin-bottom: 20px;
    }
    .card .btn {
        background: var(--gradient-accent);
        color: white;
        border: none;
        padding: 10px 25px;
        border-radius: 25px;
        font-weight: 500;
        transition: all 0.3s ease;
    }
    .card .btn:hover {
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(79, 172, 254, 0.4);
    }

    /* Services Enhanced */
    .service-box {
        text-align: center;
        padding: 40px 20px;
        border-radius: 15px;
        transition: all 0.3s ease;
        background: white;
        box-shadow: 0 5px 20px rgba(0,0,0,0.08);
        margin-bottom: 30px;
        position: relative;
        overflow: hidden;
    }
    .service-box::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: var(--gradient-accent);
        transition: all 0.3s ease;
        z-index: 1;
        opacity: 0.05;
    }
    .service-box:hover::before {
        left: 0;
    }
    .service-box:hover {
        transform: translateY(-10px);
        box-shadow: 0 15px 40px rgba(0,0,0,0.15);
    }
    .service-box i {
        font-size: 50px;
        background: var(--gradient-secondary);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
        margin-bottom: 20px;
        position: relative;
        z-index: 2;
    }
    .service-box h5 {
        font-weight: 600;
        margin-bottom: 15px;
        color: var(--dark-color);
        position: relative;
        z-index: 2;
    }
    .service-box p {
        color: #666;
        font-size: 0.9rem;
        position: relative;
        z-index: 2;
    }

    /* NEW GALLERY SECTION STYLES */
    .gallery-section {
        padding: 100px 0;
        background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
    }

    .section-header {
        text-align: center;
        margin-bottom: 80px;
    }

    .section-subtitle {
        font-size: 1.3rem;
        color: #666;
        margin-top: 25px;
        font-weight: 400;
    }

    .gallery-container {
        max-width: 1400px;
        margin: 0 auto;
        padding: 0 20px;
    }

    .gallery-grid {
        display: grid;
        grid-template-columns: repeat(6, 1fr);
        grid-template-rows: repeat(4, 150px);
        gap: 15px;
        height: 615px;
    }

    .gallery-item {
        position: relative;
        overflow: hidden;
        border-radius: 20px;
        cursor: pointer;
        transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
        background: white;
    }

    .gallery-item:hover {
        transform: translateY(-10px) scale(1.02);
        box-shadow: 0 20px 40px rgba(0, 0, 0, 0.2);
        z-index: 10;
    }

    .gallery-item img {
        width: 100%;
        height: 100%;
        object-fit: cover;
        transition: transform 0.5s ease;
        border-radius: 20px;
    }

    .gallery-item:hover img {
        transform: scale(1.1);
    }

    /* Specific Grid Positioning - Matches your image exactly */
    .gallery-item.item-1 {
        grid-column: 1 / 3;
        grid-row: 1 / 3;
    }

    .gallery-item.item-2 {
        grid-column: 5 / 7;
        grid-row: 2 / 4;
    }

    .gallery-item.item-3 {
        grid-column: 6 / 7;
        grid-row: 1 / 2;
    }

    .gallery-item.item-4 {
        grid-column: 3 / 5;
        grid-row: 1 / 2;
    }

    .gallery-item.item-5 {
        grid-column: 3 / 4;
        grid-row: 2 / 3;
    }

    .gallery-item.item-6 {
        grid-column: 4 / 5;
        grid-row: 2 / 3;
    }

    .gallery-item.item-7 {
        grid-column: 1 / 2;
        grid-row: 3 / 4;
    }

    .gallery-item.item-8 {
        grid-column: 2 / 3;
        grid-row: 3 / 4;
    }

    .gallery-item.item-9 {
        grid-column: 3 / 4;
        grid-row: 3 / 4;
    }

    .gallery-item.item-10 {
        grid-column: 1 / 2;
        grid-row: 4 / 5;
    }

    .gallery-item.item-11 {
        grid-column: 2 / 3;
        grid-row: 4 / 5;
    }

    .gallery-item.item-12 {
        grid-column: 3 / 4;
        grid-row: 4 / 5;
    }

    /* Additional items for the extra gallery items */
    .gallery-item.item-13 {
        grid-column: 4 / 5;
        grid-row: 3 / 4;
    }

    .gallery-item.item-14 {
        grid-column: 5 / 6;
        grid-row: 1 / 2;
    }

    /* Overlay Styling */
    .gallery-overlay {
        position: absolute;
        bottom: 0;
        left: 0;
        right: 0;
        background: linear-gradient(to top, rgba(0,0,0,0.9) 0%, rgba(0,0,0,0.3) 70%, transparent 100%);
        color: white;
        padding: 20px;
        transform: translateY(100%);
        transition: transform 0.4s ease;
        border-radius: 0 0 20px 20px;
    }

    .gallery-item:hover .gallery-overlay {
        transform: translateY(0);
    }

    .gallery-overlay h3 {
        font-size: 1.4rem;
        font-weight: 700;
        margin-bottom: 5px;
        text-shadow: 1px 1px 2px rgba(0,0,0,0.5);
    }

    .gallery-overlay p {
        font-size: 1rem;
        opacity: 0.9;
        margin: 0;
        display: flex;
        align-items: center;
        gap: 6px;
    }

    /* Special Items */
    .gallery-item.text-overlay {
        background: linear-gradient(45deg, #667eea 0%, #764ba2 100%);
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
    }

    .gallery-text {
        text-align: center;
        z-index: 2;
        position: relative;
    }

    .gallery-text h3 {
        font-size: 1.8rem;
        font-weight: 700;
        margin-bottom: 8px;
        text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
    }

    .gallery-text p {
        font-size: 1.2rem;
        opacity: 0.9;
        margin: 0;
    }

    .gallery-item.empty-space {
        background: linear-gradient(135deg, #2c3e50 0%, #34495e 100%);
        display: flex;
        align-items: center;
        justify-content: center;
        color: white;
    }

    .coming-soon {
        text-align: center;
    }

    .coming-soon i {
        font-size: 2rem;
        margin-bottom: 10px;
        opacity: 0.7;
    }

    .coming-soon p {
        font-size: 0.9rem;
        line-height: 1.2;
        opacity: 0.8;
        margin: 0;
    }

    .gallery-item.fun-element {
        background: linear-gradient(135deg, #a8edea 0%, #fed6e3 100%);
        display: flex;
        align-items: center;
        justify-content: center;
        position: relative;
    }

    .cherry-bg {
        font-size: 4rem;
        opacity: 0.8;
    }

    /* Gallery Modal */
    .gallery-modal {
        display: none;
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: rgba(0, 0, 0, 0.95);
        z-index: 1000;
        padding: 50px;
        backdrop-filter: blur(10px);
    }

    .gallery-modal.active {
        display: flex;
        align-items: center;
        justify-content: center;
        animation: fadeIn 0.3s ease;
    }

    @keyframes fadeIn {
        from { opacity: 0; }
        to { opacity: 1; }
    }

    .gallery-modal-content {
        position: relative;
        max-width: 90%;
        max-height: 90%;
        animation: zoomIn 0.3s ease;
    }

    @keyframes zoomIn {
        from { transform: scale(0.5); opacity: 0; }
        to { transform: scale(1); opacity: 1; }
    }

    .gallery-modal img {
        width: 100%;
        height: 100%;
        object-fit: contain;
        border-radius: 15px;
        box-shadow: 0 20px 60px rgba(0, 0, 0, 0.5);
    }

    .gallery-modal-close {
        position: absolute;
        top: -50px;
        right: -50px;
        color: white;
        font-size: 2.5rem;
        cursor: pointer;
        background: rgba(255, 255, 255, 0.1);
        width: 60px;
        height: 60px;
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        transition: all 0.3s ease;
    }

    .gallery-modal-close:hover {
        background: rgba(255, 255, 255, 0.2);
        transform: scale(1.1);
    }

    /* Reviews Enhanced */
    .review-card {
        background: white;
        border-radius: 20px;
        padding: 30px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.1);
        transition: all 0.3s ease;
        position: relative;
        overflow: hidden;
    }
    .review-card::before {
        content: '"';
        position: absolute;
        top: -10px;
        left: 20px;
        font-size: 8rem;
        color: var(--secondary-color);
        opacity: 0.1;
        font-family: Georgia, serif;
    }
    .review-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 20px 40px rgba(0,0,0,0.15);
    }
    .reviewer-info {
        display: flex;
        align-items: center;
        margin-bottom: 20px;
    }
    .reviewer-img {
        width: 60px;
        height: 60px;
        border-radius: 50%;
        margin-right: 15px;
        border: 3px solid var(--secondary-color);
    }
    .reviewer-name {
        font-weight: 600;
        color: var(--dark-color);
        margin: 0;
    }
    .stars {
        color: #ffd700;
        font-size: 1.2rem;
        margin-top: 15px;
    }

    /* Contact Enhanced */
    .contact-card {
        background: var(--gradient-primary);
        color: white;
        border-radius: 20px;
        padding: 40px;
        text-align: center;
        box-shadow: 0 15px 40px rgba(102, 126, 234, 0.3);
    }
    .contact-info {
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 15px 0;
        font-size: 1.1rem;
    }
    .contact-info i {
        margin-right: 15px;
        font-size: 1.3rem;
        color: var(--secondary-color);
    }

    /* Carousel Controls Enhanced */
    .carousel-control-prev,
    .carousel-control-next {
        width: 50px;
        height: 50px;
        background: var(--gradient-secondary);
        border-radius: 50%;
        top: 50%;
        transform: translateY(-50%);
        opacity: 0.8;
        transition: all 0.3s ease;
    }
    .carousel-control-prev:hover,
    .carousel-control-next:hover {
        opacity: 1;
        transform: translateY(-50%) scale(1.1);
    }

    /* Responsive Design */
    @media (max-width: 1200px) {
        .gallery-grid {
            grid-template-columns: repeat(4, 1fr);
            grid-template-rows: repeat(6, 120px);
            gap: 12px;
            height: 735px;
        }
        
        .gallery-item.item-1 {
            grid-column: 1 / 3;
            grid-row: 1 / 3;
        }
        
        .gallery-item.item-2 {
            grid-column: 3 / 5;
            grid-row: 1 / 3;
        }
        
        .gallery-item.item-3 {
            grid-column: 1 / 2;
            grid-row: 3 / 4;
        }
        
        .gallery-item.item-4 {
            grid-column: 2 / 4;
            grid-row: 3 / 4;
        }
        
        .gallery-item.item-5 {
            grid-column: 4 / 5;
            grid-row: 3 / 4;
        }
        
        .gallery-item.item-6 {
            grid-column: 1 / 3;
            grid-row: 4 / 6;
        }
        
        .gallery-item.item-7 {
            grid-column: 3 / 4;
            grid-row: 4 / 5;
        }
        
        .gallery-item.item-8 {
            grid-column: 4 / 5;
            grid-row: 4 / 5;
        }
        
        .gallery-item.item-9 {
            grid-column: 3 / 4;
            grid-row: 5 / 6;
        }
        
        .gallery-item.item-10 {
            grid-column: 4 / 5;
            grid-row: 5 / 6;
        }
        
        .gallery-item.item-11 {
            grid-column: 1 / 2;
            grid-row: 6 / 7;
        }
        
        .gallery-item.item-12 {
            grid-column: 2 / 3;
            grid-row: 6 / 7;
        }
        
        .gallery-item.item-13 {
            grid-column: 3 / 4;
            grid-row: 6 / 7;
        }
        
        .gallery-item.item-14 {
            grid-column: 4 / 5;
            grid-row: 6 / 7;
        }
    }

    @media (max-width: 768px) {
        .hero h1 {
            font-size: 2.5rem;
        }
        .hero p {
            font-size: 1.2rem;
        }
        .section-title {
            font-size: 2rem;
        }
        .navbar-brand {
            font-size: 1.5rem;
        }
        
        .gallery-grid {
            grid-template-columns: repeat(2, 1fr);
            grid-template-rows: repeat(8, 150px);
            gap: 10px;
            height: 1265px;
        }
        
        .gallery-item.item-1 {
            grid-column: 1 / 3;
            grid-row: 1 / 3;
        }
        
        .gallery-item.item-2 {
            grid-column: 1 / 3;
            grid-row: 3 / 5;
        }
        
        .gallery-item.item-3,
        .gallery-item.item-4,
        .gallery-item.item-5,
        .gallery-item.item-6,
        .gallery-item.item-7,
        .gallery-item.item-8,
        .gallery-item.item-9,
        .gallery-item.item-10,
        .gallery-item.item-11,
        .gallery-item.item-12,
        .gallery-item.item-13,
        .gallery-item.item-14 {
            grid-column: span 1;
            grid-row: span 1;
        }
        
        .gallery-overlay {
            padding: 15px;
        }
        
        .gallery-overlay h3 {
            font-size: 1.2rem;
        }
    }

    @media (max-width: 480px) {
        .gallery-grid {
            grid-template-columns: 1fr;
            grid-template-rows: repeat(14, 200px);
            gap: 10px;
            height: 2910px;
        }
        
        .gallery-item.item-1,
        .gallery-item.item-2,
        .gallery-item.item-3,
        .gallery-item.item-4,
        .gallery-item.item-5,
        .gallery-item.item-6,
        .gallery-item.item-7,
        .gallery-item.item-8,
        .gallery-item.item-9,
        .gallery-item.item-10,
        .gallery-item.item-11,
        .gallery-item.item-12,
        .gallery-item.item-13,
        .gallery-item.item-14 {
            grid-column: 1;
            grid-row: span 1;
        }
        
        .section-title {
            font-size: 2rem;
        }
    }

    /* Smooth Scroll */
    html {
        scroll-behavior: smooth;
    }

    /* Loading Animation */
    .fade-in {
        animation: fadeInUp 0.8s ease-out;
    }

    /* Footer Enhancement */
    .footer {
        background: var(--gradient-primary);
        color: white;
        padding: 50px 0 30px 0;
        margin-top: 80px;
    }
    .footer h5 {
        color: white;
        margin-bottom: 20px;
        font-weight: 600;
    }
    .footer p, .footer a {
        color: rgba(255,255,255,0.8);
        text-decoration: none;
        transition: color 0.3s ease;
    }
    .footer a:hover {
        color: var(--secondary-color);
    }
    .social-icons a {
        display: inline-block;
        width: 40px;
        height: 40px;
        background: rgba(255,255,255,0.1);
        color: white;
        text-align: center;
        line-height: 40px;
        border-radius: 50%;
        margin-right: 10px;
        transition: all 0.3s ease;
    }
    .social-icons a:hover {
        background: var(--secondary-color);
        transform: translateY(-3px);
    }
</style>
</head>
<body>

<!-- Navbar -->
<nav class="navbar navbar-expand-lg fixed-top">
  <div class="container">
    <a class="navbar-brand" href="#">✈ Tripzy</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarNav">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item"><a class="nav-link" href="#home">Home</a></li>
        <li class="nav-item"><a class="nav-link" href="#popular">Destinations</a></li>
        <li class="nav-item"><a class="nav-link" href="#services">Services</a></li>
        <li class="nav-item"><a class="nav-link" href="#gallery">Gallery</a></li>
        <li class="nav-item"><a class="nav-link" href="#reviews">Reviews</a></li>
        <li class="nav-item"><a class="nav-link" href="#contact">Contact</a></li>
        <li class="nav-item"><a class="nav-link" href="Index.jsp"><i class="fa fa-user"></i></a></li>
      </ul>
    </div>
  </div>
</nav>

<!-- Hero Section -->
<section id="home" class="hero">
    <div class="hero-content">
        <h1>ADVENTURE AWAITS</h1>
        <p>Discover breathtaking destinations with Tripzy - Your trusted travel companion</p>
        <a href="#popular" class="btn btn-lg">Start Your Journey</a>
    </div>
</section>

<!-- Popular Places Section -->
<section id="popular" class="container fade-in">
    <h2 class="section-title">🇮🇳 Popular Places in India</h2>

    <div id="placesCarousel" class="carousel slide" data-bs-ride="carousel">
      <div class="carousel-inner">

        <!-- First Slide (3 cards) -->
        <div class="carousel-item active">
          <div class="row g-4">
            <div class="col-md-4">
              <div class="card">
                <img src="https://images.unsplash.com/photo-1524492412937-b28074a5d7da" class="card-img-top" alt="Taj Mahal, Agra">
                <div class="card-body">
                  <h5 class="card-title">Taj Mahal, Agra</h5>
                  <p class="card-text">The crown jewel of India - a magnificent white marble monument and UNESCO World Heritage Site.</p>
                  <a href="#" class="btn">Explore Agra</a>
                </div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card">
                <img src="https://images.unsplash.com/photo-1512343879784-a960bf40e7f2" class="card-img-top" alt="Goa Beaches">
                <div class="card-body">
                  <h5 class="card-title">Goa</h5>
                  <p class="card-text">Golden beaches, vibrant nightlife, and Portuguese colonial architecture make Goa a perfect getaway.</p>
                  <a href="#" class="btn">Explore Goa</a>
                </div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card">
                <img src="https://images.unsplash.com/photo-1544735716-392fe2489ffa" class="card-img-top" alt="Kerala Backwaters">
                <div class="card-body">
                  <h5 class="card-title">Kerala Backwaters</h5>
                  <p class="card-text">God's Own Country with serene backwaters, lush greenery, and traditional houseboats.</p>
                  <a href="#" class="btn">Explore Kerala</a>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Second Slide (3 cards) -->
        <div class="carousel-item">
          <div class="row g-4">
            <div class="col-md-4">
              <div class="card">
                <img src="https://images.unsplash.com/photo-1570168007204-dfb528c6958f" class="card-img-top" alt="Rajasthan Desert">
                <div class="card-body">
                  <h5 class="card-title">Rajasthan</h5>
                  <p class="card-text">Land of kings with magnificent palaces, forts, and the golden Thar Desert.</p>
                  <a href="TourList.jsp" class="btn">Explore Rajasthan</a>
                </div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card">
                <img src="https://images.unsplash.com/photo-1626621341517-bbf3d9990a23" class="card-img-top" alt="Ladakh">
                <div class="card-body">
                  <h5 class="card-title">Ladakh</h5>
                  <p class="card-text">The Land of High Passes with stunning landscapes, monasteries, and adventure sports.</p>
                  <a href="TourList.jsp" class="btn">Explore Ladakh</a>
                </div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card">
                <img src="https://images.unsplash.com/photo-1582510003544-4d00b7f74220" class="card-img-top" alt="Himachal Pradesh">
                <div class="card-body">
                  <h5 class="card-title">Himachal Pradesh</h5>
                  <p class="card-text">Hill stations, snow-capped mountains, and adventure activities in the lap of Himalayas.</p>
                  <a href="TourList.jsp" class="btn">Explore Himachal</a>
                </div>
              </div>
            </div>
          </div>
        </div>

        <!-- Third Slide (3 cards) -->
        <div class="carousel-item">
          <div class="row g-4">
            <div class="col-md-4">
              <div class="card">
                <img src="https://www.andbeyond.com/wp-content/uploads/sites/5/iStock_000058485880_XXXLarge.jpg" class="card-img-top" alt="Varanasi">
                <div class="card-body">
                  <h5 class="card-title">Varanasi</h5>
                  <p class="card-text">One of the world's oldest cities, spiritual capital with ancient ghats along the Ganges.</p>
                  <a href="TourList.jsp" class="btn">Explore Varanasi</a>
                </div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card">
                <img src="https://static.toiimg.com/photo/103532002.cms" class="card-img-top" alt="Mumbai">
                <div class="card-body">
                  <h5 class="card-title">Mumbai</h5>
                  <p class="card-text">The City of Dreams - Bollywood capital with bustling markets and colonial architecture.</p>
                  <a href="TourList.jsp" class="btn">Explore Mumbai</a>
                </div>
              </div>
            </div>
            <div class="col-md-4">
              <div class="card">
                <img src="https://www.beautifulworld.com/wp-content/uploads/2017/07/Port-Blair-Resort-1024x576.jpg.webp" class="card-img-top" alt="Andaman Islands">
                <div class="card-body">
                  <h5 class="card-title">Andaman Islands</h5>
                  <p class="card-text">Pristine beaches, coral reefs, and crystal-clear waters perfect for water sports.</p>
                  <a href="TourList.jsp" class="btn">Explore Andaman</a>
                </div>
              </div>
            </div>
          </div>
        </div>

      </div>

      <!-- Controls -->
      <button class="carousel-control-prev" type="button" data-bs-target="#placesCarousel" data-bs-slide="prev">
        <span class="carousel-control-prev-icon"></span>
      </button>
      <button class="carousel-control-next" type="button" data-bs-target="#placesCarousel" data-bs-slide="next">
        <span class="carousel-control-next-icon"></span>
      </button>
    </div>
</section>

<!-- Services Section -->
<section id="services" class="container fade-in">
    <h2 class="section-title">🛎 Our Services</h2>
    <div class="row g-4">
        <div class="col-md-4">
            <div class="service-box">
                <i class="fas fa-hotel"></i>
                <h5>Luxury Hotels</h5>
                <p>Handpicked premium accommodations that offer comfort, elegance, and exceptional service.</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="service-box">
                <i class="fas fa-utensils"></i>
                <h5>Gourmet Dining</h5>
                <p>Experience local cuisines and fine dining options curated by our food experts.</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="service-box">
                <i class="fas fa-shield-alt"></i>
                <h5>24/7 Support</h5>
                <p>Round-the-clock assistance and safety guidance for a worry-free travel experience.</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="service-box">
                <i class="fas fa-train"></i>
                <h5>Train Booking</h5>
                <p>Exclusive deals on train tickets with easy rescheduling and priority assistance.</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="service-box">
                <i class="fas fa-plane-departure"></i>
                <h5>Flight Booking</h5>
                <p>Best deals on flights with flexible booking options and priority customer service.</p>
            </div>
        </div>
        <div class="col-md-4">
            <div class="service-box">
                <i class="fas fa-mountain"></i>
                <h5>Adventure Tours</h5>
                <p>Thrilling outdoor activities and adventure sports for the ultimate adrenaline experience.</p>
            </div>
        </div>
    </div>
</section>

<!-- GALLERY SECTION-->
<section class="gallery-section" id="gallery">
    <div class="container">
        <div class="section-header text-center mb-5">
            <h2 class="section-title">📸 Destination Gallery</h2>
            <p class="section-subtitle">Explore breathtaking destinations around the world</p>
        </div>
        
        <div class="gallery-container">
            <div class="gallery-grid">
                <!-- Large Taj Mahal - Top Left (2x2) -->
                <div class="gallery-item item-1">
                    <img src="https://images.unsplash.com/photo-1564507592333-c60657eea523" alt="Taj Mahal" loading="lazy">
                    <div class="gallery-overlay">
                        <h3>Taj Mahal</h3>
                        <p><i class="fas fa-map-marker-alt"></i> Agra, India</p>
                    </div>
                </div>
                
                <!-- Mountain Landscape - Right Side (2x2) -->
                <div class="gallery-item item-2">
                    <img src="https://images.unsplash.com/photo-1506905925346-21bda4d32df4" alt="Himalayan Mountains" loading="lazy">
                    <div class="gallery-overlay">
                        <h3>Himalayas</h3>
                        <p><i class="fas fa-mountain"></i> Nepal/India</p>
                    </div>
                </div>
                
                <!-- Kashmir Valley - Top Right Small -->
                <div class="gallery-item item-3">
                    <img src="https://images.unsplash.com/photo-1512343879784-a960bf40e7f2" alt="Kashmir Valley" loading="lazy">
                    <div class="gallery-overlay">
                        <h3>Kashmir Valley</h3>
                        <p><i class="fas fa-leaf"></i> Paradise on Earth</p>
                    </div>
                </div>
                
                <!-- Rajasthan Desert - Wide with Text Overlay -->
                <div class="gallery-item item-4 text-overlay">
                    <img src="https://images.unsplash.com/photo-1477587458883-47145ed94245" alt="Thar Desert" loading="lazy">
                    <div class="gallery-text">
                        <h3>Thar Desert</h3>
                        <p>Rajasthan</p>
                    </div>
                </div>
                
                <!-- Snow Mountains -->
                <div class="gallery-item item-5">
                    <img src="https://images.unsplash.com/photo-1626621341517-bbf3d9990a23" alt="Ladakh Mountains" loading="lazy">
                    <div class="gallery-overlay">
                        <h3>Ladakh</h3>
                        <p><i class="fas fa-snowflake"></i> Snow Mountains</p>
                    </div>
                </div>
                
                <!-- Goa Beach -->
                <div class="gallery-item item-6">
                    <img src="https://images.unsplash.com/photo-1506748686214-e9df14d4d9d0" alt="Goa Beach" loading="lazy">
                    <div class="gallery-overlay">
                        <h3>Goa Beaches</h3>
                        <p><i class="fas fa-umbrella-beach"></i> Coastal Paradise</p>
                    </div>
                </div>
                
                <!-- New Image - Santorini -->
                <div class="gallery-item item-7">
                    <img src="https://images.unsplash.com/photo-1502602898657-3e91760cbb34" alt="Santorini" loading="lazy">
                    <div class="gallery-overlay">
                        <h3>Santorini</h3>
                        <p><i class="fas fa-water"></i> Greece</p>
                    </div>
                </div>
                
                <!-- Hotel Room -->
                <div class="gallery-item item-8">
                    <img src="https://images.unsplash.com/photo-1521783988139-89397d761dce" alt="Luxury Hotel" loading="lazy">
                    <div class="gallery-overlay">
                        <h3>Luxury Hotels</h3>
                        <p><i class="fas fa-bed"></i> Premium Stays</p>
                    </div>
                </div>
                
                <!-- Mountain Sunrise -->
                <div class="gallery-item item-9">
                    <img src="https://images.unsplash.com/photo-1506744038136-46273834b3fb" alt="Mountain Sunrise" loading="lazy">
                    <div class="gallery-overlay">
                        <h3>Mountain Views</h3>
                        <p><i class="fas fa-sun"></i> Breathtaking Sunrises</p>
                    </div>
                </div>
                
                <!-- Rishikesh -->
                <div class="gallery-item item-10">
                    <img src="https://images.unsplash.com/photo-1544735716-392fe2489ffa" alt="Rishikesh Temple" loading="lazy">
                    <div class="gallery-overlay">
                        <h3>Rishikesh</h3>
                        <p><i class="fas fa-om"></i> Yoga Capital</p>
                    </div>
                </div>
                
                <!-- South Indian Temple -->
                <div class="gallery-item item-11">
                    <img src="https://images.unsplash.com/photo-1582510003544-4d00b7f74220" alt="South Indian Temple" loading="lazy">
                    <div class="gallery-overlay">
                        <h3>South India</h3>
                        <p><i class="fas fa-place-of-worship"></i> Temple Architecture</p>
                    </div>
                </div>
                
                <!-- Maldives -->
                <div class="gallery-item item-12">
                    <img src="https://images.unsplash.com/photo-1507525428034-b723cf961d3e" alt="Maldives" loading="lazy">
                    <div class="gallery-overlay">
                        <h3>Maldives</h3>
                        <p><i class="fas fa-water"></i> Tropical Paradise</p>
                    </div>
                </div>
                
                <!-- Paris -->
                <div class="gallery-item item-13">
                    <img src="https://images.unsplash.com/photo-1502602898657-3e91760cbb34" alt="Paris Eiffel Tower" loading="lazy">
                    <div class="gallery-overlay">
                        <h3>Paris</h3>
                        <p><i class="fas fa-city"></i> France</p>
                    </div>
                </div>

                <!-- Dubai -->
                <div class="gallery-item item-14">
                    <img src="https://img.freepik.com/premium-photo/red-fort-india-delhi-famous-fortress-sunny-day-view-view_400112-645.jpg?semt=ais_hybrid&w=740&q=80" alt="Red Fort" loading="lazy">
                    <div class="gallery-overlay">
                        <h3>Red Fort</h3>
                        <p><i class="fas fa-building"></i> Delhi</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Gallery Modal -->
<div class="gallery-modal" id="galleryModal">
    <div class="gallery-modal-content">
        <div class="gallery-modal-close">&times;</div>
        <img src="" alt="" id="modalImage">
    </div>
</div>

<!-- Review Section -->
<section id="reviews" class="container my-5 fade-in">
    <h2 class="section-title">⭐ What Our Travelers Say</h2>
    <div class="row g-4">
        <div class="col-md-4">
            <div class="review-card">
                <div class="reviewer-info">
                    <img src="https://randomuser.me/api/portraits/women/44.jpg" class="reviewer-img" alt="Sophia Williams">
                    <h6 class="reviewer-name">Sophia Williams</h6>
                </div>
                <p>Tripzy made my European adventure absolutely incredible! Every detail was perfectly planned, from luxury hotels to authentic local experiences. Can't wait to book my next trip!</p>
                <div class="stars">★★★★★</div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="review-card">
                <div class="reviewer-info">
                    <img src="https://randomuser.me/api/portraits/men/32.jpg" class="reviewer-img" alt="Arjun Patel">
                    <h6 class="reviewer-name">Arjun Patel</h6>
                </div>
                <p>Outstanding service! The team at Tripzy went above and beyond to ensure our honeymoon in Maldives was perfect. Professional, reliable, and truly caring about customer satisfaction.</p>
                <div class="stars">★★★★★</div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="review-card">
                <div class="reviewer-info">
                    <img src="https://randomuser.me/api/portraits/women/68.jpg" class="reviewer-img" alt="Emma Johnson">
                    <h6 class="reviewer-name">Emma Johnson</h6>
                </div>
                <p>Best travel agency I've ever worked with! From booking to the actual trip, everything was seamless. Their 24/7 support gave me peace of mind throughout my solo adventure in Japan.</p>
                <div class="stars">★★★★★</div>
            </div>
        </div>
    </div>
</section>

<!-- Contact Us Section -->
<section id="contact" class="container my-5 fade-in">
    <h2 class="section-title">📞 Get In Touch</h2>
    <div class="row justify-content-center">
        <div class="col-md-8">
            <div class="contact-card">
                <h3 class="mb-4">Ready to Start Your Adventure?</h3>
                <p class="mb-4">Contact our travel experts today and let us create your perfect getaway!</p>
                
                <div class="contact-info">
                    <i class="fas fa-map-marker-alt"></i>
                    <span>123 Travel Plaza, Connaught Place, New Delhi, India 110001</span>
                </div>
                
                <div class="contact-info">
                    <i class="fas fa-envelope"></i>
                    <span>hello@tripzy.com</span>
                </div>
                
                <div class="contact-info">
                    <i class="fas fa-phone"></i>
                    <span>+91 98765 43210</span>
                </div>
                
                <div class="contact-info">
                    <i class="fas fa-clock"></i>
                    <span>24/7 Customer Support Available</span>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- Footer -->
<footer class="footer">
    <div class="container">
        <div class="row">
            <div class="col-md-4">
                <h5>✈ Tripzy</h5>
                <p>Your trusted travel companion for unforgettable adventures around the world. Creating memories that last a lifetime.</p>
                <div class="social-icons mt-3">
                    <a href="#"><i class="fab fa-facebook-f"></i></a>
                    <a href="#"><i class="fab fa-twitter"></i></a>
                    <a href="#"><i class="fab fa-instagram"></i></a>
                    <a href="#"><i class="fab fa-linkedin-in"></i></a>
                </div>
            </div>
            <div class="col-md-2">
                <h5>Quick Links</h5>
                <p><a href="#home">Home</a></p>
                <p><a href="#popular">Destinations</a></p>
                <p><a href="#services">Services</a></p>
                <p><a href="#gallery">Gallery</a></p>
            </div>
            <div class="col-md-3">
                <h5>Services</h5>
                <p><a href="#">Flight Booking</a></p>
                <p><a href="#">Hotel Reservations</a></p>
                <p><a href="#">Tour Packages</a></p>
                <p><a href="#">Travel Insurance</a></p>
            </div>
            <div class="col-md-3">
                <h5>Contact Info</h5>
                <p><i class="fas fa-phone"></i> +91 98765 43210</p>
                <p><i class="fas fa-envelope"></i> hello@tripzy.com</p>
                <p><i class="fas fa-map-marker-alt"></i> New Delhi, India</p>
            </div>
        </div>
        <hr style="margin: 30px 0; opacity: 0.3;">
        <div class="text-center">
            <p>&copy; 2024 Tripzy. All rights reserved. | Made with ❤ for travelers</p>
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
// Navbar scroll effect
window.addEventListener('scroll', function() {
    const navbar = document.querySelector('.navbar');
    if (window.scrollY > 50) {
        navbar.classList.add('scrolled');
    } else {
        navbar.classList.remove('scrolled');
    }
});

// Smooth scrolling for navigation links
document.querySelectorAll('a[href^="#"]').forEach(anchor => {
    anchor.addEventListener('click', function (e) {
        e.preventDefault();
        const target = document.querySelector(this.getAttribute('href'));
        if (target) {
            target.scrollIntoView({
                behavior: 'smooth',
                block: 'start'
            });
        }
    });
});

// Gallery modal functionality
document.addEventListener('DOMContentLoaded', function() {
    const galleryItems = document.querySelectorAll('.gallery-item:not(.empty-space):not(.text-overlay):not(.fun-element)');
    const modal = document.getElementById('galleryModal');
    const modalImg = document.getElementById('modalImage');
    const closeBtn = document.querySelector('.gallery-modal-close');

    galleryItems.forEach(item => {
        item.addEventListener('click', function() {
            const img = this.querySelector('img');
            if (img) {
                modalImg.src = img.src;
                modalImg.alt = img.alt;
                modal.classList.add('active');
                document.body.style.overflow = 'hidden';
            }
        });
    });

    // Close modal functions
    function closeModal() {
        modal.classList.remove('active');
        document.body.style.overflow = 'auto';
    }

    closeBtn.addEventListener('click', closeModal);
    modal.addEventListener('click', function(e) {
        if (e.target === modal) closeModal();
    });

    // Keyboard navigation
    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape' && modal.classList.contains('active')) {
            closeModal();
        }
    });
});

// Fade in animation on scroll
const observerOptions = {
    threshold: 0.1,
    rootMargin: '0px 0px -50px 0px'
};

const observer = new IntersectionObserver(function(entries) {
    entries.forEach(entry => {
        if (entry.isIntersecting) {
            entry.target.classList.add('fade-in');
        }
    });
}, observerOptions);

document.querySelectorAll('section').forEach(section => {
    observer.observe(section);
});
</script>
</body>
</html>