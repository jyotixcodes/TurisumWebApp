<%@ page import="java.sql.*" %>
<%@ page import="MASTER.Dao.FlightDao" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>All Flights - Tripzy</title>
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
        --gradient-warning: linear-gradient(135deg, #ff9a9e 0%, #fecfef 100%);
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
        min-height: 100vh;
    }

    /* Background Hero - Modern Sky/Plane Scene */
    .flight-hero {
        position: fixed;
        top: 0;
        left: 0;
        height: 100vh;
        width: 100vw;
        background: linear-gradient(rgba(44,62,80,0.4), rgba(44,62,80,0.5)), 
                    url('https://images.unsplash.com/photo-1507525428034-b723cf961d3e') no-repeat center center/cover;
        z-index: -1;
        overflow: hidden;
    }

    .flight-hero::before {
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

    .table-container {
        background: rgba(255, 255, 255, 0.96);
        border-radius: 20px;
        box-shadow: 0 20px 50px rgba(0, 0, 0, 0.15);
        padding: 25px;
        backdrop-filter: blur(16px);
        border: 1px solid rgba(255, 255, 255, 0.2);
        overflow: hidden;
    }

    .table {
        margin-bottom: 0;
        border-radius: 15px;
        overflow: hidden;
        box-shadow: 0 8px 25px rgba(0, 0, 0, 0.1);
    }

    .table-dark {
        background: var(--gradient-success);
        color: white;
    }

    .table-dark th {
        border: none;
        padding: 15px 12px;
        font-weight: 600;
        font-size: 0.95rem;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .table tbody tr {
        background: rgba(255, 255, 255, 0.9);
        transition: all 0.3s ease;
    }

    .table tbody tr:hover {
        background: rgba(67, 233, 123, 0.1);
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
    }

    .table tbody td {
        padding: 15px 12px;
        vertical-align: middle;
        border-color: rgba(0, 0, 0, 0.05);
        font-size: 0.9rem;
    }

    .flight-logo {
        width: 40px;
        height: 40px;
        object-fit: contain;
        margin-right: 12px;
        border-radius: 8px;
        box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
    }

    .flight-info {
        display: flex;
        align-items: center;
        font-weight: 500;
    }

    .flight-info span {
        color: var(--dark-color);
        font-weight: 600;
    }

    .flight-number {
        background: var(--gradient-success);
        color: white;
        padding: 4px 12px;
        border-radius: 15px;
        font-weight: 600;
        font-size: 0.85rem;
        display: inline-block;
        box-shadow: 0 3px 10px rgba(67, 233, 123, 0.3);
    }

    .airport-badge {
        background: var(--gradient-accent);
        color: white;
        padding: 3px 10px;
        border-radius: 12px;
        font-size: 0.8rem;
        font-weight: 500;
        display: inline-block;
    }

    .date-time {
        color: var(--dark-color);
        font-weight: 500;
        font-size: 0.85rem;
    }

    /* NEW: Price Badge Styling */
    .price-badge {
        background: var(--gradient-warning);
        color: white;
        padding: 6px 14px;
        border-radius: 20px;
        font-weight: 700;
        font-size: 0.9rem;
        display: inline-block;
        box-shadow: 0 4px 15px rgba(255, 154, 158, 0.3);
    }

    .no-flights {
        text-align: center;
        padding: 40px;
        color: #666;
        font-size: 1.1rem;
    }

    .no-flights i {
        font-size: 3rem;
        color: #ddd;
        margin-bottom: 15px;
        display: block;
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

        .table-container {
            padding: 15px;
            border-radius: 15px;
        }

        .table {
            font-size: 0.8rem;
        }

        .table-dark th,
        .table tbody td {
            padding: 10px 8px;
        }

        .floating-icon {
            display: none;
        }

        .flight-logo {
            width: 30px;
            height: 30px;
            margin-right: 8px;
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

        .table-container {
            padding: 10px;
        }

        .table {
            font-size: 0.75rem;
        }

        .flight-info {
            flex-direction: column;
            align-items: flex-start;
            gap: 5px;
        }

        .flight-logo {
            width: 25px;
            height: 25px;
        }
    }

    /* Scroll to top button */
    .scroll-top {
        position: fixed;
        bottom: 30px;
        right: 30px;
        background: var(--gradient-success);
        color: white;
        border: none;
        border-radius: 50%;
        width: 50px;
        height: 50px;
        font-size: 1.2rem;
        box-shadow: 0 8px 25px rgba(67, 233, 123, 0.3);
        transition: all 0.3s ease;
        z-index: 1000;
        display: none;
    }

    .scroll-top:hover {
        transform: translateY(-3px);
        box-shadow: 0 12px 35px rgba(67, 233, 123, 0.4);
    }
</style>
</head>
<body>

<div class="flight-hero">
    <!-- Floating Elements -->
    <div class="floating-elements">
        <div class="floating-icon"><i class="fas fa-plane"></i></div>
        <div class="floating-icon"><i class="fas fa-plane-departure"></i></div>
        <div class="floating-icon"><i class="fas fa-plane-arrival"></i></div>
        <div class="floating-icon"><i class="fas fa-cloud"></i></div>
        <div class="floating-icon"><i class="fas fa-globe"></i></div>
    </div>
</div>

<div class="container">
    <h3 class="page-title">
        <i class="fas fa-list-alt"></i>
        All Available Flights
    </h3>
    
    <div class="table-container">
        <div class="table-responsive">
            <table class="table table-hover">
                <thead class="table-dark text-center">
                    <tr>
                        <th><i class="fas fa-hashtag me-2"></i>ID</th>
                        <th><i class="fas fa-plane me-2"></i>Flight</th>
                        <th><i class="fas fa-ticket-alt me-2"></i>Flight No</th>
                        <th><i class="fas fa-plane-departure me-2"></i>Origin</th>
                        <th><i class="fas fa-plane-arrival me-2"></i>Destination</th>
                        <th><i class="fas fa-calendar-alt me-2"></i>Date</th>
                        <th><i class="fas fa-clock me-2"></i>Takeoff</th>
                        <th><i class="fas fa-clock me-2"></i>Landing</th>
                        <th><i class="fas fa-rupee-sign me-2"></i>Price</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    FlightDao fdao = new FlightDao();
                    ResultSet rs = fdao.getAllFlights();

                    boolean found = false;
                    while (rs != null && rs.next()) {
                        found = true;
                %>
                    <tr>
                        <td class="text-center"><%= rs.getInt("ID") %></td>
                        <td>
                            <div class="flight-info">
                                <img src="<%= rs.getString("FLIGHT_LOGO") %>" alt="logo" class="flight-logo">
                                <span><%= rs.getString("FLIGHT_NAME") %></span>
                            </div>
                        </td>
                        <td class="text-center">
                            <span class="flight-number"><%= rs.getString("FLIGHT_NO") %></span>
                        </td>
                        <td>
                            <span class="airport-badge"><%= rs.getString("ORIGIN") %></span>
                        </td>
                        <td>
                            <span class="airport-badge"><%= rs.getString("DESTINATION") %></span>
                        </td>
                        <td class="text-center">
                            <span class="date-time"><%= rs.getDate("FLIGHT_DATE") %></span>
                        </td>
                        <td class="text-center">
                            <span class="date-time"><%= rs.getTime("TAKEOFF_TIME") %></span>
                        </td>
                        <td class="text-center">
                            <span class="date-time"><%= rs.getTime("LANDING_TIME") %></span>
                        </td>
                        <td class="text-center">
                            <span class="price-badge">₹<%= String.format("%.2f", rs.getDouble("PRICE")) %></span>
                        </td>
                    </tr>
                <%
                    }
                    if (!found) {
                %>
                    <tr>
                        <td colspan="9" class="no-flights">
                            <i class="fas fa-plane"></i>
                            <div>No flights found!</div>
                            <small class="text-muted">Please check back later for available flights.</small>
                        </td>
                    </tr>
                <%
                    }
                %>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Scroll to top button -->
<button class="scroll-top" id="scrollTop">
    <i class="fas fa-chevron-up"></i>
</button>

<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
<script>
// Scroll to top functionality
const scrollTopBtn = document.getElementById('scrollTop');

window.addEventListener('scroll', function() {
    if (window.pageYOffset > 300) {
        scrollTopBtn.style.display = 'block';
    } else {
        scrollTopBtn.style.display = 'none';
    }
});

scrollTopBtn.addEventListener('click', function() {
    window.scrollTo({
        top: 0,
        behavior: 'smooth'
    });
});

// Add loading animation for table rows
document.addEventListener('DOMContentLoaded', function() {
    const rows = document.querySelectorAll('tbody tr');
    rows.forEach((row, index) => {
        setTimeout(() => {
            row.style.opacity = '1';
            row.style.transform = 'translateY(0)';
        }, index * 50);
    });
});
</script>

<style>
/* Initial state for loading animation */
tbody tr {
    opacity: 0;
    transform: translateY(20px);
    transition: all 0.5s ease;
}
</style>

</body>
</html>
