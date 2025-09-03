<%@ page import="java.util.*" %>
<%@ page import="MASTER.Dao.HotelDao" %>
<%@ page import="MASTER.Dto.HotelDto" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hotel Search Results - Tripzy</title>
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
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            min-height: 100vh;
        }

        /* Background Hero - Hotel Theme */
        .hotel-hero {
            position: fixed;
            top: 0;
            left: 0;
            height: 100vh;
            width: 100vw;
            background: linear-gradient(rgba(44,62,80,0.4), rgba(44,62,80,0.5)), 
                        url('https://images.unsplash.com/photo-1564501049412-61c2a3083791') no-repeat center center/cover;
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
            padding-top: 30px;
            padding-bottom: 50px;
        }

        .page-title {
            text-align: center;
            margin-bottom: 30px;
            color: white;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
            font-weight: 700;
            font-size: 2.2rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }

        .page-title i {
            color: var(--secondary-color);
            font-size: 2.5rem;
        }

        .search-info {
            text-align: center;
            color: white;
            margin-bottom: 30px;
            font-size: 1.2rem;
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.5);
        }

        .results-container {
            background: rgba(255, 255, 255, 0.96);
            border-radius: 20px;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.15);
            padding: 25px;
            backdrop-filter: blur(16px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            overflow: hidden;
        }

        .hotel-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
            overflow: hidden;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            border: 1px solid rgba(255, 255, 255, 0.3);
            backdrop-filter: blur(10px);
            height: 100%;
            display: flex;
            flex-direction: column;
        }

        .hotel-card:hover {
            transform: translateY(-15px) scale(1.02);
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.2);
        }

        .hotel-image-wrapper {
            position: relative;
            overflow: hidden;
            height: 200px;
            background: var(--gradient-primary);
        }

        .hotel-image {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.4s ease;
        }

        .hotel-card:hover .hotel-image {
            transform: scale(1.1);
        }

        .price-badge {
            position: absolute;
            top: 15px;
            right: 15px;
            background: var(--gradient-success);
            color: white;
            padding: 8px 16px;
            border-radius: 20px;
            font-weight: 700;
            font-size: 1rem;
            box-shadow: 0 5px 15px rgba(67, 233, 123, 0.4);
        }

        .rating-badge {
            position: absolute;
            bottom: 15px;
            left: 15px;
            background: rgba(255, 255, 255, 0.9);
            color: var(--primary-color);
            padding: 8px 12px;
            border-radius: 15px;
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .hotel-content {
            padding: 25px;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
        }

        .hotel-name {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--dark-color);
            margin-bottom: 15px;
            background: var(--gradient-accent);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            line-height: 1.3;
        }

        .hotel-info {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 10px;
            font-size: 0.95rem;
            color: #666;
        }

        .hotel-info i {
            color: var(--accent-color);
            width: 16px;
            text-align: center;
        }

        .hotel-info strong {
            color: var(--dark-color);
            font-weight: 600;
        }

        .star {
            color: #ffc107;
            font-size: 1.2rem;
            margin-right: 2px;
            text-shadow: 0 0 5px rgba(255, 193, 7, 0.3);
        }

        .star-muted {
            color: #dee2e6;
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
            gap: 10px;
        }

        .alert-warning {
            background: linear-gradient(135deg, #fff3cd 0%, #ffeaa7 100%);
            color: #856404;
            border-left: 4px solid #ffc107;
        }

        .alert-danger {
            background: linear-gradient(135deg, #f8d7da 0%, #f5c6cb 100%);
            color: #721c24;
            border-left: 4px solid #dc3545;
        }

        .results-counter {
            text-align: center;
            margin-bottom: 25px;
            font-size: 1.1rem;
            font-weight: 600;
            color: var(--accent-color);
        }

        /* Loading Animation */
        .hotel-card {
            opacity: 0;
            animation: fadeInUp 0.6s ease-out forwards;
        }

        .hotel-card:nth-child(1) { animation-delay: 0.1s; }
        .hotel-card:nth-child(2) { animation-delay: 0.2s; }
        .hotel-card:nth-child(3) { animation-delay: 0.3s; }
        .hotel-card:nth-child(4) { animation-delay: 0.4s; }
        .hotel-card:nth-child(5) { animation-delay: 0.5s; }
        .hotel-card:nth-child(6) { animation-delay: 0.6s; }

        @keyframes fadeInUp {
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .page-title {
                font-size: 1.8rem;
                margin-bottom: 25px;
            }

            .page-title i {
                font-size: 2rem;
            }

            .results-container {
                padding: 15px;
                border-radius: 15px;
            }

            .hotel-content {
                padding: 20px;
            }

            .floating-icon {
                display: none;
            }

            .hotel-name {
                font-size: 1.3rem;
            }
        }

        @media (max-width: 576px) {
            .container {
                padding-left: 10px;
                padding-right: 10px;
            }

            .page-title {
                font-size: 1.5rem;
            }

            .results-container {
                padding: 10px;
            }

            .hotel-content {
                padding: 15px;
            }

            .hotel-info {
                font-size: 0.85rem;
            }
        }
    </style>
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
</div>

<div class="container">
    <h2 class="page-title">
        <i class="fas fa-search"></i>
        Hotel Search Results
    </h2>
    
    <%
        String searchLocation = request.getParameter("location");
        if (searchLocation != null && !searchLocation.trim().isEmpty()) {
    %>
        <div class="search-info">
            <i class="fas fa-map-marker-alt me-2"></i>
            Showing results for: <strong>"<%= searchLocation %>"</strong>
        </div>
    <% } %>
    
    <div class="results-container">
        <%
            try {
                if (searchLocation == null || searchLocation.trim().isEmpty()) {
        %>
                    <div class="alert alert-warning">
                        <i class="fas fa-exclamation-triangle"></i>
                        No search location specified. Please enter a location to search for hotels.
                    </div>
        <%
                } else {
                    HotelDao dao = new HotelDao();
                    List<HotelDto> hotelList = dao.searchHotelsByLocation(searchLocation.trim());
                    
                    // Null check
                    if (hotelList == null) {
                        hotelList = new ArrayList<>();
                    }
                    
                    if (!hotelList.isEmpty()) {
        %>
                        <div class="results-counter">
                            <i class="fas fa-hotel me-2"></i>
                            Found <strong><%= hotelList.size() %></strong> hotel<%= hotelList.size() == 1 ? "" : "s" %> matching your search
                        </div>

                        <div class="row">
                            <%
                                for(HotelDto hdto : hotelList) {
                            %>
                            <div class="col-lg-4 col-md-6 mb-4">
                                <div class="hotel-card">
                                    <div class="hotel-image-wrapper">
                                        <img src="<%= hdto.getSafeImageUrl() %>" 
                                             alt="<%= hdto.getSafeHotelName() %>" 
                                             class="hotel-image"
                                             onerror="this.src='https://images.unsplash.com/photo-1564501049412-61c2a3083791'">
                                        
                                        <div class="price-badge"><%= hdto.getFormattedPrice() %></div>
                                        
                                        <% if (hdto.hasRating()) { %>
                                            <div class="rating-badge">
                                                <i class="fas fa-star" style="color: #ffd700;"></i>
                                                <%= hdto.getRatingAsInt() %>
                                            </div>
                                        <% } %>
                                    </div>
                                    
                                    <div class="hotel-content">
                                        <div class="hotel-name"><%= hdto.getSafeHotelName() %></div>
                                        
                                        <div class="hotel-info">
                                            <i class="fas fa-map-marker-alt"></i>
                                            <strong>Location:</strong> <%= hdto.getSafeLocation() %>
                                        </div>
                                        
                                        <div class="hotel-info">
                                            <i class="fas fa-rupee-sign"></i>
                                            <strong>Per Night:</strong> <%= hdto.getFormattedPrice() %>
                                        </div>
                                        
                                        <div class="hotel-info">
                                            <i class="fas fa-phone"></i>
                                            <strong>Contact:</strong> <%= hdto.getSafeContactNumber() %>
                                        </div>
                                        
                                        <div class="hotel-info">
                                            <i class="fas fa-envelope"></i>
                                            <strong>Email:</strong> <%= hdto.getSafeEmail() %>
                                        </div>
                                        
                                        <div class="hotel-info">
                                            <i class="fas fa-users"></i>
                                            <strong>Capacity:</strong> <%= hdto.getCapacity_adults() %> Adults, 
                                            <%= hdto.getCapacity_children() %> Children
                                        </div>
                                        
                                        <div class="hotel-info">
                                            <i class="fas fa-star"></i>
                                            <strong>Rating:</strong> 
                                            <% 
                                                int rating = hdto.getRatingAsInt();
                                                for(int i = 1; i <= rating; i++) { 
                                            %>
                                                <span class="star">★</span>
                                            <% } 
                                                for(int i = rating + 1; i <= 5; i++) { 
                                            %>
                                                <span class="star star-muted">★</span>
                                            <% } %>
                                            (<%= rating %>/5)
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <% } %>
                        </div>
        <%
                    } else {
        %>
                        <div class="alert alert-warning">
                            <i class="fas fa-exclamation-triangle"></i>
                            No hotels found for location: <strong>"<%= searchLocation %>"</strong>
                            <br><small class="text-muted mt-2 d-block">Please try searching for a different location or check your spelling.</small>
                        </div>
        <%
                    }
                }
            } catch (Exception e) {
                e.printStackTrace();
        %>
                <div class="alert alert-danger">
                    <i class="fas fa-exclamation-circle"></i>
                    <strong>Error occurred while searching for hotels:</strong><br>
                    <%= e.getMessage() %>
                    <br><small class="text-muted mt-2 d-block">Please try again or contact support if the problem persists.</small>
                </div>
        <%
            }
        %>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
<script>
// Enhanced animations and interactions
document.addEventListener('DOMContentLoaded', function() {
    // Stagger card animations
    const cards = document.querySelectorAll('.hotel-card');
    const observer = new IntersectionObserver((entries) => {
        entries.forEach((entry, index) => {
            if (entry.isIntersecting) {
                setTimeout(() => {
                    entry.target.style.opacity = '1';
                    entry.target.style.transform = 'translateY(0)';
                }, index * 100);
            }
        });
    }, { threshold: 0.1 });

    cards.forEach(card => {
        observer.observe(card);
    });

    // Image error handling
    const images = document.querySelectorAll('.hotel-image');
    images.forEach(img => {
        img.addEventListener('error', function() {
            this.src = 'https://images.unsplash.com/photo-1564501049412-61c2a3083791';
        });
    });
});
</script>

</body>
</html>
