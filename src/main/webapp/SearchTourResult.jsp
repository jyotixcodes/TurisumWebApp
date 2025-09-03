<%@ page import="java.sql.*" %>
<%@ page import="MASTER.Utilities.ConnectionUtilities" %>
<%@ page import="java.util.*" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Search Tour Results - Tripzy</title>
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
        --gradient-success: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
        --gradient-accent: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    }

    body {
        font-family: 'Poppins', sans-serif;
        background: var(--light-color);
        color: var(--dark-color);
        line-height: 1.6;
    }

    /* Header Section */
    .page-header {
        background: var(--gradient-primary);
        color: white;
        padding: 50px 0;
        text-align: center;
        margin-bottom: 40px;
    }

    .page-header h1 {
        font-size: 2.5rem;
        font-weight: 700;
        margin-bottom: 10px;
        letter-spacing: 1px;
    }

    .search-criteria {
        background: rgba(255, 255, 255, 0.1);
        border-radius: 15px;
        padding: 15px 20px;
        margin-top: 20px;
        display: inline-block;
        backdrop-filter: blur(10px);
    }

    .search-criteria span {
        margin: 0 15px;
        font-weight: 500;
    }

    /* Tour Cards */
    .tour-card {
        background: white;
        border-radius: 25px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        overflow: hidden;
        transition: all 0.4s ease;
        margin-bottom: 30px;
        display: flex;
        flex-direction: row;
        position: relative;
    }

    .tour-card:hover {
        transform: translateY(-10px) scale(1.02);
        box-shadow: 0 20px 50px rgba(0, 0, 0, 0.15);
    }

    .tour-image-wrapper {
        position: relative;
        width: 320px;
        min-width: 320px;
        height: 250px;
        overflow: hidden;
    }

    .tour-image {
        width: 100%;
        height: 100%;
        object-fit: cover;
        transition: transform 0.4s ease;
    }

    .tour-card:hover .tour-image {
        transform: scale(1.1);
    }

    .price-badge {
        position: absolute;
        top: 20px;
        right: 20px;
        background: var(--gradient-success);
        color: white;
        padding: 8px 16px;
        border-radius: 25px;
        font-weight: 700;
        font-size: 1rem;
        box-shadow: 0 4px 15px rgba(67, 233, 123, 0.4);
    }

    .category-badge {
        position: absolute;
        bottom: 20px;
        left: 20px;
        background: rgba(255, 255, 255, 0.9);
        color: var(--primary-color);
        padding: 6px 12px;
        border-radius: 15px;
        font-size: 0.85rem;
        font-weight: 600;
    }

    .tour-content {
        padding: 30px;
        flex-grow: 1;
        display: flex;
        flex-direction: column;
        justify-content: space-between;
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
        margin-bottom: 20px;
        display: -webkit-box;
        -webkit-line-clamp: 3;
        -webkit-box-orient: vertical;
        overflow: hidden;
        flex-grow: 1;
    }

    .tour-meta {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 20px;
        padding: 15px 0;
        border-top: 1px solid #eee;
        border-bottom: 1px solid #eee;
    }

    .duration-info {
        display: flex;
        align-items: center;
        gap: 8px;
        background: rgba(78, 205, 196, 0.1);
        color: var(--secondary-color);
        padding: 8px 16px;
        border-radius: 20px;
        font-weight: 600;
    }

    .rating-info {
        display: flex;
        align-items: center;
        gap: 5px;
        color: #ffc107;
    }

    .book-btn {
        background: var(--gradient-primary);
        color: white;
        border: none;
        border-radius: 30px;
        padding: 15px 30px;
        font-weight: 700;
        font-size: 1.1rem;
        text-decoration: none;
        display: inline-flex;
        align-items: center;
        gap: 10px;
        transition: all 0.3s ease;
        justify-content: center;
        width: 100%;
    }

    .book-btn:hover {
        background: var(--gradient-accent);
        color: white;
        text-decoration: none;
        transform: translateY(-2px);
        box-shadow: 0 10px 25px rgba(79, 172, 254, 0.4);
    }

    /* Results Stats */
    .results-stats {
        background: white;
        border-radius: 15px;
        padding: 20px;
        margin-bottom: 30px;
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
        text-align: center;
    }

    .results-count {
        font-size: 1.2rem;
        font-weight: 600;
        color: var(--accent-color);
    }

    /* Empty State */
    .empty-state {
        text-align: center;
        padding: 100px 20px;
        background: white;
        border-radius: 25px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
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
        margin: 0 auto 30px;
    }

    .search-again-btn {
        background: var(--gradient-accent);
        color: white;
        border: none;
        border-radius: 25px;
        padding: 12px 30px;
        font-weight: 600;
        text-decoration: none;
        display: inline-flex;
        align-items: center;
        gap: 10px;
        transition: all 0.3s ease;
    }

    .search-again-btn:hover {
        background: var(--gradient-primary);
        color: white;
        text-decoration: none;
        transform: translateY(-2px);
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        .tour-card {
            flex-direction: column;
        }
        
        .tour-image-wrapper {
            width: 100%;
            height: 250px;
        }
        
        .tour-content {
            padding: 20px;
        }
        
        .page-header h1 {
            font-size: 2rem;
        }
        
        .search-criteria {
            font-size: 0.9rem;
        }
        
        .search-criteria span {
            margin: 0 8px;
            display: block;
            margin-bottom: 5px;
        }
    }
</style>
</head>
<body>

<!-- Page Header -->
<div class="page-header">
    <div class="container">
        <h1><i class="fas fa-search me-3"></i>Tour Search Results</h1>
        
        <%
            String destination = request.getParameter("destination");
            String category = request.getParameter("category");
            String duration = request.getParameter("duration");
            String priceRange = request.getParameter("priceRange");
        %>
        
        <div class="search-criteria">
            <strong>Search Criteria:</strong>
            <% if (destination != null && !destination.trim().isEmpty()) { %>
                <span><i class="fas fa-map-marker-alt"></i> <%= destination %></span>
            <% } %>
            <% if (category != null && !category.trim().isEmpty()) { %>
                <span><i class="fas fa-tags"></i> <%= category %></span>
            <% } %>
            <% if (duration != null && !duration.trim().isEmpty()) { %>
                <span><i class="fas fa-calendar-alt"></i> <%= duration %> days</span>
            <% } %>
            <% if (priceRange != null && !priceRange.trim().isEmpty()) { %>
                <span><i class="fas fa-rupee-sign"></i> <%= priceRange %></span>
            <% } %>
        </div>
    </div>
</div>

<div class="container">
    <%
        List<Map<String, Object>> tourList = new ArrayList<>();
        int resultCount = 0;
        
        try {
            Connection con = new ConnectionUtilities().getconn();
            
            // Build dynamic query
            StringBuilder query = new StringBuilder("SELECT * FROM tours WHERE is_active = TRUE");
            List<String> params = new ArrayList<>();
            
            if (destination != null && !destination.trim().isEmpty()) {
                query.append(" AND LOWER(location) LIKE LOWER(?)");
                params.add("%" + destination.trim() + "%");
            }
            
            if (category != null && !category.trim().isEmpty()) {
                query.append(" AND LOWER(category) LIKE LOWER(?)");
                params.add("%" + category.trim() + "%");
            }
            
            if (duration != null && !duration.trim().isEmpty()) {
                if (duration.equals("1-3")) {
                    query.append(" AND duration BETWEEN 1 AND 3");
                } else if (duration.equals("4-7")) {
                    query.append(" AND duration BETWEEN 4 AND 7");
                } else if (duration.equals("8-15")) {
                    query.append(" AND duration BETWEEN 8 AND 15");
                } else if (duration.equals("16+")) {
                    query.append(" AND duration >= 16");
                }
            }
            
            if (priceRange != null && !priceRange.trim().isEmpty()) {
                if (priceRange.equals("0-10000")) {
                    query.append(" AND price <= 10000");
                } else if (priceRange.equals("10000-25000")) {
                    query.append(" AND price BETWEEN 10000 AND 25000");
                } else if (priceRange.equals("25000-50000")) {
                    query.append(" AND price BETWEEN 25000 AND 50000");
                } else if (priceRange.equals("50000+")) {
                    query.append(" AND price > 50000");
                }
            }
            
            query.append(" ORDER BY id DESC");
            
            // Debug output
            System.out.println("🔍 Search Query: " + query.toString());
            System.out.println("🔍 Parameters: " + params);
            
            PreparedStatement ps = con.prepareStatement(query.toString());
            
            // Set parameters
            for (int i = 0; i < params.size(); i++) {
                ps.setString(i + 1, params.get(i));
            }
            
            ResultSet rs = ps.executeQuery();
            
            // Convert ResultSet to List
            while (rs.next()) {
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
            
            resultCount = tourList.size();
            
            rs.close();
            ps.close();
            con.close();
    %>
    
    <!-- Results Stats -->
    <div class="results-stats">
        <div class="results-count">
            <i class="fas fa-list-ul me-2"></i>
            Found <%= resultCount %> tour package<%= resultCount == 1 ? "" : "s" %> matching your criteria
        </div>
    </div>

    <% if (!tourList.isEmpty()) { %>
        <% for (Map<String, Object> tour : tourList) { %>
            <!-- Tour Card -->
            <div class="tour-card">
                <div class="tour-image-wrapper">
                    <% if (tour.get("image_url") != null && !((String)tour.get("image_url")).trim().isEmpty()) { %>
                    <img src="<%= tour.get("image_url") %>" alt="<%= tour.get("name") %>" class="tour-image" loading="lazy">
                    <% } else { %>
                    <div class="tour-image d-flex align-items-center justify-content-center" style="background: var(--gradient-primary); color: white; font-size: 3rem;">
                        <i class="fas fa-mountain"></i>
                    </div>
                    <% } %>
                    <div class="price-badge">₹<%= String.format("%.0f", (Double)tour.get("price")) %></div>
                    <% if (tour.get("category") != null && !((String)tour.get("category")).trim().isEmpty()) { %>
                    <div class="category-badge"><%= tour.get("category") %></div>
                    <% } %>
                </div>

                <div class="tour-content">
                    <div>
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
                    </div>

                    <div>
                        <div class="tour-meta">
                            <div class="duration-info">
                                <i class="fas fa-calendar-alt"></i>
                                <%= tour.get("duration") %> day<%= (Integer)tour.get("duration") > 1 ? "s" : "" %>
                            </div>
                            <div class="rating-info">
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                                <i class="fas fa-star"></i>
                                <i class="far fa-star"></i>
                                <span class="ms-2" style="color: #666;">4.2</span>
                            </div>
                        </div>

                        <a href="TourBooking.jsp?id=<%= tour.get("id") %>" class="book-btn">
                            <i class="fas fa-calendar-check"></i>
                            Book This Tour
                        </a>
                    </div>
                </div>
            </div>
        <% } %>
    <% } else { %>
        <!-- Empty State -->
        <div class="empty-state">
            <i class="fas fa-search"></i>
            <h3>No Tours Found</h3>
            <p>Sorry, we couldn't find any tour packages matching your search criteria. Try adjusting your filters or search for different destinations.</p>
            <a href="SearchTour.jsp" class="search-again-btn">
                <i class="fas fa-search"></i>
                Search Again
            </a>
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
</body>
</html>
