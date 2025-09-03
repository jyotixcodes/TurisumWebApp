<%@ page import="java.sql.*" %>
<%@ page import="MASTER.Dao.TourDao" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tour Packages - Tripzy</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

    <!-- Keep your existing CSS styles here -->
    <style>
        /* Your existing CSS styles */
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
            background: url('https://images.unsplash.com/photo-1488646953014-85cb44e25828') no-repeat center center/cover;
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

        .tour-card {
            background: white;
            border-radius: 25px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            overflow: hidden;
            transition: all 0.4s ease;
            margin-bottom: 40px;
            height: 100%;
        }

        .tour-card:hover {
            transform: translateY(-15px) scale(1.02);
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.2);
        }

        .card-image-wrapper {
            position: relative;
            overflow: hidden;
            height: 280px;
            background: var(--gradient-primary);
        }

        .card-image {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.4s ease;
        }

        .tour-card:hover .card-image {
            transform: scale(1.1);
        }

        .price-badge {
            position: absolute;
            top: 20px;
            right: 20px;
            background: var(--gradient-success);
            color: white;
            padding: 10px 20px;
            border-radius: 50px;
            font-weight: 700;
            font-size: 1.1rem;
            box-shadow: 0 5px 15px rgba(67, 233, 123, 0.4);
        }

        .card-content {
            padding: 30px;
        }

        .tour-title {
            font-size: 1.8rem;
            font-weight: 700;
            color: var(--primary-color);
            margin-bottom: 12px;
            line-height: 1.3;
        }

        .tour-location {
            display: flex;
            align-items: center;
            gap: 8px;
            color: var(--accent-color);
            font-weight: 500;
            margin-bottom: 15px;
            font-size: 1.1rem;
        }

        .tour-description {
            color: #666;
            font-size: 1rem;
            line-height: 1.6;
            margin-bottom: 25px;
            display: -webkit-box;
            -webkit-line-clamp: 3;
            -webkit-box-orient: vertical;
            overflow: hidden;
        }

        .card-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 25px;
            padding: 15px 0;
            border-top: 1px solid #eee;
            border-bottom: 1px solid #eee;
        }

        .duration-badge {
            display: flex;
            align-items: center;
            gap: 8px;
            background: rgba(78, 205, 196, 0.1);
            color: var(--secondary-color);
            padding: 8px 16px;
            border-radius: 20px;
            font-weight: 600;
        }

        .category-badge {
            background: rgba(255, 107, 107, 0.1);
            color: var(--primary-color);
            padding: 6px 12px;
            border-radius: 15px;
            font-size: 0.9rem;
            font-weight: 600;
        }

        .book-btn {
            background: var(--gradient-primary);
            color: white;
            border: none;
            border-radius: 30px;
            padding: 15px 35px;
            font-weight: 700;
            font-size: 1.1rem;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            transition: all 0.3s ease;
            width: 100%;
            justify-content: center;
        }

        .book-btn:hover {
            color: white;
            text-decoration: none;
            transform: translateY(-2px);
            box-shadow: 0 10px 25px rgba(255, 107, 107, 0.4);
        }

        .empty-state {
            text-align: center;
            padding: 100px 20px;
            background: rgba(255, 255, 255, 0.95);
            border-radius: 25px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.1);
            backdrop-filter: blur(10px);
            margin: 50px 0;
        }

        .empty-state i {
            font-size: 5rem;
            color: var(--secondary-color);
            margin-bottom: 30px;
            opacity: 0.7;
        }

        .empty-state h3 {
            color: var(--dark-color);
            margin-bottom: 20px;
            font-size: 2rem;
        }

        .empty-state p {
            color: #666;
            font-size: 1.2rem;
            max-width: 500px;
            margin: 0 auto;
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
            
            .card-content {
                padding: 20px;
            }
            
            .tour-title {
                font-size: 1.5rem;
            }
        }
    </style>
</head>
<body>

<!-- Page Header -->
<div class="page-header">
    <div class="container">
        <h1><i class="fas fa-globe-americas me-3"></i>Tour Packages</h1>
        <p>Discover amazing destinations and create unforgettable memories with our curated travel experiences</p>
    </div>
</div>

<div class="container">
    <!-- Search Section -->
    <div class="search-section">
        <form class="search-form" method="get" action="TourList.jsp">
            <input type="text" 
                   name="location" 
                   class="search-input"
                   placeholder="🔍 Search tours by location (e.g., Kerala, Goa, Himachal)..."
                   value="<%= request.getParameter("location") != null ? request.getParameter("location") : "" %>">
            <button type="submit" class="search-btn">
                <i class="fas fa-search"></i>
                Search Tours
            </button>
            <a href="TourList.jsp" class="show-all-btn">
                <i class="fas fa-list me-2"></i>Show All
            </a>
        </form>
    </div>

    <%
        // Handle search and pagination - Same as Hotel Pattern
        String searchLocation = request.getParameter("location");
        
        int currentPage = 1;
        int recordsPerPage = 6;
        if (request.getParameter("page") != null) {
            currentPage = Integer.parseInt(request.getParameter("page"));
        }

        int totalRecords = 0;
        boolean hasResults = false;
        
        try {
            // Convert ResultSet to List to avoid connection issues
            List<Map<String, Object>> tourList = new ArrayList<>();
            
            TourDao tourDao = new TourDao();
            ResultSet rs = null;
            
            // Check if search is performed
            if (searchLocation != null && !searchLocation.trim().isEmpty()) {
                // Search by location
                rs = tourDao.searchToursByLocation(searchLocation.trim(), (currentPage - 1) * recordsPerPage, recordsPerPage);
                totalRecords = tourDao.getTotalSearchCount(searchLocation.trim());
            } else {
                // Show all tours
                rs = tourDao.getToursByPage((currentPage - 1) * recordsPerPage, recordsPerPage);
                totalRecords = tourDao.getTotalTourCount();
            }
            
            // Convert ResultSet to List to avoid connection issues
            while (rs != null && rs.next()) {
                Map<String, Object> tour = new HashMap<>();
                tour.put("id", rs.getInt("id"));
                tour.put("name", rs.getString("name"));
                tour.put("location", rs.getString("location"));
                tour.put("description", rs.getString("description"));
                tour.put("image_url", rs.getString("image_url"));
                tour.put("category", rs.getString("category"));
                tour.put("duration", rs.getInt("duration"));
                tour.put("price", rs.getDouble("price"));
                tourList.add(tour);
            }
            
            hasResults = !tourList.isEmpty();
            int totalPages = (int) Math.ceil((double) totalRecords / recordsPerPage);
    %>

    <!-- Results Counter -->
    <div class="text-center">
        <div class="results-counter">
            <i class="fas fa-route me-2"></i>
            Found <strong><%= totalRecords %></strong> tour package<%= totalRecords == 1 ? "" : "s" %>
            <% if (searchLocation != null && !searchLocation.trim().isEmpty()) { %>
                in "<%= searchLocation %>"
            <% } %>
        </div>
    </div>

    <% if (hasResults) { %>
        <div class="row">
            <% for (Map<String, Object> tour : tourList) { %>
                <div class="col-lg-4 col-md-6 mb-4">
                    <div class="tour-card">
                        <div class="card-image-wrapper">
                            <% if (tour.get("image_url") != null && !((String)tour.get("image_url")).trim().isEmpty()) { %>
                            <img src="<%= tour.get("image_url") %>" alt="<%= tour.get("name") %>" class="card-image" loading="lazy">
                            <% } else { %>
                            <div class="card-image d-flex align-items-center justify-content-center" style="background: var(--gradient-primary); color: white; font-size: 3rem;">
                                <i class="fas fa-mountain"></i>
                            </div>
                            <% } %>
                            <div class="price-badge">₹<%= String.format("%.0f", (Double)tour.get("price")) %></div>
                        </div>

                        <div class="card-content">
                            <h3 class="tour-title"><%= tour.get("name") %></h3>
                            
                            <% if (tour.get("location") != null && !((String)tour.get("location")).trim().isEmpty()) { %>
                            <div class="tour-location">
                                <i class="fas fa-map-marker-alt"></i>
                                <%= tour.get("location") %>
                            </div>
                            <% } %>

                            <% if (tour.get("description") != null && !((String)tour.get("description")).trim().isEmpty()) { %>
                            <p class="tour-description"><%= tour.get("description") %></p>
                            <% } %>

                            <div class="card-meta">
                                <div class="duration-badge">
                                    <i class="fas fa-calendar-alt"></i>
                                    <%= tour.get("duration") %> day<%= (Integer)tour.get("duration") > 1 ? "s" : "" %>
                                </div>
                                <% if (tour.get("category") != null && !((String)tour.get("category")).trim().isEmpty()) { %>
                                <div class="category-badge"><%= tour.get("category") %></div>
                                <% } %>
                            </div>

                            <a href="TourBooking.jsp?id=<%= tour.get("id") %>" class="book-btn">
                                <i class="fas fa-calendar-check"></i>
                                Book Now
                            </a>
                        </div>
                    </div>
                </div>
            <% } %>
        </div>

        <!-- Pagination -->
        <% if (totalPages > 1) { %>
        <div class="pagination-wrapper">
            <nav aria-label="Tour pagination">
                <ul class="pagination">
                    <% if (currentPage > 1) { %>
                    <li class="page-item">
                        <a class="page-link" href="?page=<%= currentPage - 1 %><%= searchLocation != null ? "&location=" + java.net.URLEncoder.encode(searchLocation, "UTF-8") : "" %>">
                            <i class="fas fa-chevron-left"></i>
                        </a>
                    </li>
                    <% } %>
                    
                    <% 
                    int startPage = Math.max(1, currentPage - 2);
                    int endPage = Math.min(totalPages, currentPage + 2);
                    
                    for (int i = startPage; i <= endPage; i++) { 
                    %>
                    <li class="page-item <%= i == currentPage ? "active" : "" %>">
                        <a class="page-link" href="?page=<%= i %><%= searchLocation != null ? "&location=" + java.net.URLEncoder.encode(searchLocation, "UTF-8") : "" %>"><%= i %></a>
                    </li>
                    <% } %>
                    
                    <% if (currentPage < totalPages) { %>
                    <li class="page-item">
                        <a class="page-link" href="?page=<%= currentPage + 1 %><%= searchLocation != null ? "&location=" + java.net.URLEncoder.encode(searchLocation, "UTF-8") : "" %>">
                            <i class="fas fa-chevron-right"></i>
                        </a>
                    </li>
                    <% } %>
                </ul>
            </nav>
        </div>
        <% } %>

    <% } else { %>
        <div class="empty-state">
            <i class="fas fa-search-location"></i>
            <h3>No Tours Found</h3>
            <% if (searchLocation != null && !searchLocation.trim().isEmpty()) { %>
                <p>Sorry, we couldn't find any tour packages in "<strong><%= searchLocation %></strong>". 
                Try searching for a different location or <a href="TourList.jsp">view all tours</a>.</p>
            <% } else { %>
                <p>We're currently updating our tour packages. Please check back soon for amazing travel experiences!</p>
            <% } %>
        </div>
    <% } %>

    <%
        } catch (Exception e) {
            e.printStackTrace();
    %>
    <div class="empty-state">
        <i class="fas fa-exclamation-triangle"></i>
        <h3>Unable to Load Tours</h3>
        <p>We're experiencing technical difficulties. Please try refreshing the page or contact support.</p>
        <div style="color: #666; font-size: 0.9rem; margin-top: 10px;">Error: <%= e.getMessage() %></div>
    </div>
    <%
        }
    %>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

<script>
// Enhanced animations and interactions
document.addEventListener('DOMContentLoaded', function() {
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
