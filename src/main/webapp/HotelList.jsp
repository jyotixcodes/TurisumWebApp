<%@ page import="java.util.*" %>
<%@ page import="MASTER.Dao.HotelDao" %>
<%@ page import="MASTER.Dto.HotelDto" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Hotels - Tripzy</title>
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

        /* Page Header */
        .page-header {
            background: var(--gradient-primary);
            color: white;
            padding: 60px 0;
            text-align: center;
            margin-bottom: 30px;
            position: relative;
            overflow: hidden;
        }

        .page-header::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: url('https://images.unsplash.com/photo-1564501049412-61c2a3083791') no-repeat center center/cover;
            opacity: 0.1;
            z-index: 1;
        }

        .page-header .container {
            position: relative;
            z-index: 2;
        }

        .page-header h1 {
            font-size: 3.5rem;
            font-weight: 700;
            margin-bottom: 15px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
            letter-spacing: 1px;
        }

        .page-header p {
            font-size: 1.3rem;
            opacity: 0.9;
            max-width: 600px;
            margin: 0 auto;
        }

        /* Search Section */
        .search-section {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.3);
            border-radius: 20px;
            padding: 30px;
            margin: -40px auto 40px;
            max-width: 800px;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.15);
            position: relative;
            z-index: 3;
        }

        .search-form {
            display: flex;
            gap: 15px;
            align-items: center;
            flex-wrap: wrap;
        }

        .search-input {
            flex: 1;
            min-width: 300px;
            padding: 15px 20px;
            border: 2px solid #e9ecef;
            border-radius: 15px;
            font-size: 1rem;
            font-family: 'Poppins', sans-serif;
            transition: all 0.3s ease;
            background: rgba(255, 255, 255, 0.9);
        }

        .search-input:focus {
            outline: none;
            border-color: var(--accent-color);
            box-shadow: 0 0 0 0.15rem rgba(69, 183, 209, 0.25);
            background: white;
        }

        .search-btn {
            padding: 15px 30px;
            background: var(--gradient-success);
            color: white;
            border: none;
            border-radius: 15px;
            font-weight: 600;
            font-size: 1rem;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .search-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(67, 233, 123, 0.4);
        }

        .show-all-btn {
            color: var(--accent-color);
            text-decoration: none;
            font-weight: 600;
            padding: 15px 20px;
            border-radius: 15px;
            transition: all 0.3s ease;
            background: rgba(69, 183, 209, 0.1);
        }

        .show-all-btn:hover {
            color: white;
            background: var(--accent-color);
            text-decoration: none;
            transform: translateY(-2px);
        }

        /* Hotel Grid */
        .hotel-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(380px, 1fr));
            gap: 30px;
            margin-top: 50px;
        }

        .hotel-card {
            background: rgba(255, 255, 255, 0.95);
            border-radius: 25px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
            overflow: hidden;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            border: 1px solid rgba(255, 255, 255, 0.3);
            backdrop-filter: blur(10px);
        }

        .hotel-card:hover {
            transform: translateY(-15px) scale(1.02);
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.2);
        }

        .hotel-image-wrapper {
            position: relative;
            overflow: hidden;
            height: 250px;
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
            top: 20px;
            right: 20px;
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
            bottom: 20px;
            left: 20px;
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

        .book-btn {
            width: 100%;
            padding: 15px 25px;
            background: var(--gradient-primary);
            color: white;
            border: none;
            border-radius: 15px;
            font-weight: 700;
            font-size: 1.1rem;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-top: 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .book-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 12px 30px rgba(102, 126, 234, 0.4);
            background: var(--gradient-secondary);
        }

        /* No Hotels State */
        .no-hotels {
            text-align: center;
            padding: 100px 20px;
            background: rgba(255, 255, 255, 0.95);
            border-radius: 25px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
            backdrop-filter: blur(10px);
            margin: 50px 0;
        }

        .no-hotels i {
            font-size: 5rem;
            color: var(--secondary-color);
            margin-bottom: 30px;
            opacity: 0.7;
        }

        .no-hotels h3 {
            color: var(--dark-color);
            margin-bottom: 15px;
            font-size: 2rem;
        }

        .no-hotels p {
            color: #666;
            font-size: 1.2rem;
        }

        /* Results Counter */
        .results-counter {
            text-align: center;
            margin: 30px 0;
            color: white;
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 15px;
            padding: 15px 25px;
            display: inline-block;
            font-weight: 600;
        }

        /* Loading Animation */
        .hotel-card {
            opacity: 0;
            transform: translateY(30px);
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
            .page-header {
                padding: 40px 0;
            }
            
            .page-header h1 {
                font-size: 2.5rem;
            }
            
            .search-section {
                margin: -30px 15px 30px;
                padding: 20px;
            }
            
            .search-form {
                flex-direction: column;
                align-items: stretch;
            }
            
            .search-input {
                min-width: auto;
                width: 100%;
            }
            
            .search-btn,
            .show-all-btn {
                width: 100%;
                justify-content: center;
            }
            
            .hotel-grid {
                grid-template-columns: 1fr;
                gap: 20px;
                padding: 0 15px;
            }
            
            .hotel-content {
                padding: 20px;
            }
            
            .hotel-name {
                font-size: 1.3rem;
            }
        }

        @media (max-width: 480px) {
            .page-header h1 {
                font-size: 2rem;
            }
            
            .hotel-image-wrapper {
                height: 200px;
            }
            
            .hotel-content {
                padding: 15px;
            }
        }
    </style>
</head>
<body>

<!-- Page Header -->
<div class="page-header">
    <div class="container">
        <h1><i class="fas fa-hotel me-3"></i>Discover Hotels</h1>
        <p>Find the perfect accommodation for your next adventure with premium comfort and exceptional service</p>
    </div>
</div>

<div class="container">
    <!-- Search Section -->
    <div class="search-section">
        <form class="search-form" method="get" action="HotelList.jsp">
            <input type="text" 
                   name="location" 
                   class="search-input"
                   placeholder="🔍 Search by location (e.g., Mumbai, Delhi, Goa)..."
                   value="<%= request.getParameter("location") != null ? request.getParameter("location") : "" %>">
            <button type="submit" class="search-btn">
                <i class="fas fa-search"></i>
                Search Hotels
            </button>
            <a href="HotelList.jsp" class="show-all-btn">
                <i class="fas fa-list me-2"></i>Show All
            </a>
        </form>
    </div>

    <%
        HotelDao hotelDao = new HotelDao();
        ArrayList<HotelDto> hotelList = new ArrayList<>();
        String searchLocation = request.getParameter("location");
        
        // Get hotels based on search or show all
        if (searchLocation != null && !searchLocation.trim().isEmpty()) {
            hotelList = hotelDao.searchHotelsByLocation(searchLocation.trim());
        } else {
            hotelList = hotelDao.getAllHotelsList();
        }
        
        int hotelCount = (hotelList != null) ? hotelList.size() : 0;
    %>

    <!-- Results Counter -->
    <div class="text-center">
        <div class="results-counter">
            <i class="fas fa-building me-2"></i>
            Found <strong><%= hotelCount %></strong> hotel<%= hotelCount == 1 ? "" : "s" %>
            <% if (searchLocation != null && !searchLocation.trim().isEmpty()) { %>
                in "<%= searchLocation %>"
            <% } %>
        </div>
    </div>

    <% if (hotelList != null && !hotelList.isEmpty()) { %>
        <div class="hotel-grid">
            <% for (HotelDto hdto : hotelList) { %>
                <div class="hotel-card">
                    <div class="hotel-image-wrapper">
                        <% if (hdto.getImage_url() != null && !hdto.getImage_url().trim().isEmpty()) { %>
                            <img src="<%= hdto.getImage_url() %>" alt="<%= hdto.getHotel_name() %>" class="hotel-image" 
                                 onerror="this.src='https://images.unsplash.com/photo-1564501049412-61c2a3083791'">
                        <% } else { %>
                            <img src="https://images.unsplash.com/photo-1564501049412-61c2a3083791" 
                                 alt="<%= hdto.getHotel_name() %>" class="hotel-image">
                        <% } %>
                        
                        <div class="price-badge">₹<%= hdto.getPrice_per_night() %></div>
                        
                        <% if (hdto.getRating() != null && hdto.getRating().doubleValue() > 0) { %>
                            <div class="rating-badge">
                                <i class="fas fa-star" style="color: #ffd700;"></i>
                                <%= hdto.getRating() %>
                            </div>
                        <% } %>
                    </div>
                    
                    <div class="hotel-content">
                        <div class="hotel-name"><%= hdto.getHotel_name() %></div>
                        
                        <div class="hotel-info">
                            <i class="fas fa-map-marker-alt"></i>
                            <strong>Location:</strong> <%= hdto.getLocation() %>
                        </div>
                        
                        <div class="hotel-info">
                            <i class="fas fa-bed"></i>
                            <strong>Per Night:</strong> ₹<%= hdto.getPrice_per_night() %>
                        </div>
                        
                        <div class="hotel-info">
                            <i class="fas fa-phone"></i>
                            <strong>Contact:</strong> <%= hdto.getContact_number() %>
                        </div>
                        
                        <div class="hotel-info">
                            <i class="fas fa-envelope"></i>
                            <strong>Email:</strong> <%= hdto.getEmail() %>
                        </div>
                        
                        <div class="hotel-info">
                            <i class="fas fa-users"></i>
                            <strong>Capacity:</strong> <%= hdto.getCapacity_adults() %> Adults, 
                            <%= hdto.getCapacity_children() %> Children
                        </div>
                        
                        <button class="book-btn" onclick="bookHotel(<%= hdto.getId() %>)">
                            <i class="fas fa-calendar-check"></i>
                            Book This Hotel
                        </button>
                    </div>
                </div>
            <% } %>
        </div>
    <% } else { %>
        <div class="no-hotels">
            <i class="fas fa-search-location"></i>
            <h3>No Hotels Found</h3>
            <% if (searchLocation != null && !searchLocation.trim().isEmpty()) { %>
                <p>Sorry, we couldn't find any hotels in "<strong><%= searchLocation %></strong>". 
                Try searching for a different location or <a href="HotelList.jsp">view all hotels</a>.</p>
            <% } else { %>
                <p>No hotels are currently available. Please check back later for amazing accommodation options!</p>
            <% } %>
        </div>
    <% } %>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>

<script>
function bookHotel(hotelId) {
    // Add loading state to button
    event.target.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i>Booking...';
    event.target.disabled = true;
    
    // Redirect to booking page
    setTimeout(() => {
        window.location.href = 'HotelBooking.jsp?id=' + hotelId;
    }, 500);
}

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

    // Search input focus effects
    const searchInput = document.querySelector('.search-input');
    if (searchInput) {
        searchInput.addEventListener('focus', function() {
            this.parentElement.style.transform = 'translateY(-2px)';
        });
        
        searchInput.addEventListener('blur', function() {
            this.parentElement.style.transform = 'translateY(0)';
        });
    }

    // Add ripple effect to buttons
    const buttons = document.querySelectorAll('.book-btn, .search-btn');
    buttons.forEach(button => {
        button.addEventListener('click', function(e) {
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
