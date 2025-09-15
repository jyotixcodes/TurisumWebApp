<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="MASTER.Dao.TourDao" %>
<%@ page import="MASTER.Dto.TourDto" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search Tours - Tripzy</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet"/>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: #ff6b6b;
            --secondary-color: #4ecdc4;
            --accent-color: #45b7d1;
            --dark-color: #2c3e50;
            --gradient-success: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
            --gradient-accent: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
        }

        body {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #f8f9fa 0%, #e9ecef 100%);
            min-height: 100vh;
            padding: 20px 0;
        }

        .search-container {
            max-width: 1200px;
            margin: 40px auto;
            padding: 30px 20px;
            background: rgba(255, 255, 255, 0.96);
            border-radius: 20px;
            box-shadow: 0 20px 50px rgba(0, 0, 0, 0.15);
            backdrop-filter: blur(16px);
        }

        .search-title {
            text-align: center;
            font-size: 2.2rem;
            font-weight: 700;
            margin-bottom: 30px;
            background: var(--gradient-success);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }

        .search-title i {
            font-size: 2.5rem;
            color: var(--accent-color);
        }

        .search-box {
            display: flex;
            gap: 15px;
            margin-bottom: 40px;
            align-items: center;
        }

        .search-input {
            flex-grow: 1;
            border-radius: 15px;
            padding: 15px 20px;
            font-size: 1.1rem;
            border: 2px solid var(--secondary-color);
            outline: none;
            font-family: 'Poppins', sans-serif;
            transition: all 0.3s ease;
            background: rgba(255, 255, 255, 0.9);
        }

        .search-input:focus {
            border-color: var(--accent-color);
            box-shadow: 0 0 0 0.15rem rgba(79, 172, 254, 0.25);
            background: white;
            transform: translateY(-1px);
        }

        .search-btn {
            background: var(--gradient-success);
            color: white;
            border: none;
            border-radius: 15px;
            padding: 15px 30px;
            font-weight: 700;
            font-size: 1.1rem;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 8px 25px rgba(67, 233, 123, 0.3);
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .search-btn:hover {
            background: var(--gradient-accent);
            transform: translateY(-3px);
            box-shadow: 0 12px 35px rgba(67, 233, 123, 0.4);
        }

        .tour-card {
            border-radius: 18px;
            overflow: hidden;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
            transition: all 0.3s ease;
            background: white;
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .tour-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 15px 40px rgba(78, 205, 196, 0.4);
        }

        .tour-image {
            width: 100%;
            height: 200px;
            object-fit: cover;
        }

        .tour-body {
            padding: 25px;
        }

        .tour-title {
            font-weight: 700;
            color: var(--dark-color);
            font-size: 1.3rem;
            margin-bottom: 10px;
        }

        .tour-location {
            font-size: 1rem;
            color: var(--accent-color);
            margin-bottom: 12px;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .tour-duration {
            font-size: 0.95rem;
            color: #666;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .tour-price {
            font-weight: 700;
            font-size: 1.4rem;
            color: var(--secondary-color);
            margin-bottom: 20px;
        }

        .book-btn {
            background: var(--gradient-success);
            border: none;
            color: white;
            font-weight: 700;
            padding: 12px 0;
            border-radius: 12px;
            width: 100%;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 5px 15px rgba(67, 233, 123, 0.3);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .book-btn:hover {
            background: var(--gradient-accent);
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(67, 233, 123, 0.4);
        }

        .no-results {
            text-align: center;
            padding: 60px 20px;
            color: #666;
        }

        .no-results i {
            font-size: 4rem;
            color: var(--accent-color);
            margin-bottom: 20px;
            opacity: 0.7;
        }

        .results-info {
            margin-bottom: 30px;
            padding: 15px 20px;
            background: rgba(67, 233, 123, 0.1);
            border-radius: 12px;
            border-left: 4px solid var(--secondary-color);
        }

        .results-info h5 {
            color: var(--dark-color);
            margin-bottom: 5px;
            font-weight: 600;
        }

        .results-info p {
            color: #666;
            margin: 0;
        }

        @media (max-width: 768px) {
            .search-container {
                margin: 20px 10px;
                padding: 20px 15px;
            }

            .search-box {
                flex-direction: column;
                gap: 10px;
            }

            .search-btn {
                width: 100%;
                justify-content: center;
            }

            .tour-card {
                margin-bottom: 25px;
            }

            .search-title {
                font-size: 1.8rem;
            }
        }
    </style>
</head>
<body>

<div class="search-container">
    <h1 class="search-title">
        <i class="fas fa-search"></i>
        Search Tour Packages
    </h1>

    <form method="get" action="SearchTour.jsp" class="search-box">
        <input type="text" name="query" placeholder="Search tours by name, location, or destination..." 
               class="search-input" value="<%= request.getParameter("query") != null ? request.getParameter("query") : "" %>" />
        <button type="submit" class="search-btn">
            <i class="fas fa-search"></i>
            Search Tours
        </button>
    </form>

    <%
        String query = request.getParameter("query");
        List<TourDto> tours = new ArrayList<>();
        TourDao tourDao = new TourDao();

        try {
            if (query != null && !query.trim().isEmpty()) {
                // Check if searchTours method exists, otherwise use manual ResultSet processing
                try {
                    tours = tourDao.searchTours(query.trim());
                } catch(Exception ex) {
                    // Fallback: Use getToursWithFilters method from your DAO
                    ResultSet rs = tourDao.getToursWithFilters(query.trim(), null, 0, 0, 0, 50);
                    while(rs != null && rs.next()) {
                        TourDto tour = new TourDto();
                        tour.setId(rs.getInt("id"));
                        tour.setName(rs.getString("name"));
                        tour.setLocation(rs.getString("location"));
                        tour.setDuration(rs.getInt("duration"));
                        tour.setPrice(rs.getDouble("price"));
                        tour.setImageUrl(rs.getString("image_url"));
                        tours.add(tour);
                    }
                    if(rs != null) rs.close();
                }
            } else {
                // Get all tours using existing getAllTours method
                try {
                    tours = tourDao.getAllToursList();
                } catch(Exception ex) {
                    // Fallback: Use existing getAllTours method
                    ResultSet rs = tourDao.getAllTours();
                    while(rs != null && rs.next()) {
                        TourDto tour = new TourDto();
                        tour.setId(rs.getInt("id"));
                        tour.setName(rs.getString("name"));
                        tour.setLocation(rs.getString("location"));
                        tour.setDuration(rs.getInt("duration"));
                        tour.setPrice(rs.getDouble("price"));
                        tour.setImageUrl(rs.getString("image_url"));
                        tours.add(tour);
                    }
                    if(rs != null) rs.close();
                }
            }
        } catch(Exception e) {
            e.printStackTrace();
        }

        if (query != null && !query.trim().isEmpty()) {
    %>
        <div class="results-info">
            <h5><i class="fas fa-info-circle"></i> Search Results</h5>
            <p>Found <%= tours.size() %> tour(s) matching "<strong><%= query %></strong>"</p>
        </div>
    <%
        }

        if (tours == null || tours.isEmpty()) {
    %>
        <div class="no-results">
            <i class="fas fa-search-minus"></i>
            <h4>No tours found</h4>
            <% if (query != null && !query.trim().isEmpty()) { %>
                <p>We couldn't find any tours matching "<strong><%= query %></strong>"</p>
                <p class="text-muted">Try searching with different keywords or browse all available tours.</p>
            <% } else { %>
                <p>No tour packages are currently available.</p>
                <p class="text-muted">Please check back later for new tour offerings.</p>
            <% } %>
        </div>
    <%
        } else {
    %>
        <div class="row">
        <%
            for (TourDto tour : tours) {
        %>
            <div class="col-lg-4 col-md-6 mb-4">
                <div class="tour-card">
                    <% if(tour.getImageUrl() != null && !tour.getImageUrl().trim().isEmpty()) { %>
                        <img src="<%= tour.getImageUrl() %>" alt="<%= tour.getName() %>" class="tour-image">
                    <% } else { %>
                        <div class="tour-image" style="background: var(--gradient-accent); display: flex; align-items: center; justify-content: center;">
                            <i class="fas fa-mountain" style="font-size: 3rem; color: white; opacity: 0.7;"></i>
                        </div>
                    <% } %>
                    
                    <div class="tour-body">
                        <h5 class="tour-title"><%= tour.getName() %></h5>
                        
                        <div class="tour-location">
                            <i class="fas fa-map-marker-alt"></i>
                            <%= tour.getLocation() %>
                        </div>
                        
                        <div class="tour-duration">
                            <i class="fas fa-calendar-alt"></i>
                            <%= tour.getDuration() %> day<%= tour.getDuration() > 1 ? "s" : "" %>
                        </div>
                        
                        <div class="tour-price">
                            Price: <%= String.format("%.2f", tour.getPrice()) %>
                        </div>
                        
                        <form action="TourBooking.jsp" method="get">
                            <input type="hidden" name="id" value="<%= tour.getId() %>">
                            <button type="submit" class="book-btn">
                                <i class="fas fa-calendar-check"></i>
                                Book Now
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        <%
            }
        %>
        </div>
    <%
        }
    %>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
</body>
</html>
