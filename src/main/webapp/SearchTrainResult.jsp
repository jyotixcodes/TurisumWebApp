<%@ page import="java.sql.*" %>
<%@ page import="MASTER.Dao.TrainDao" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Train Search Results - Tripzy</title>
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

    /* Background Hero - Train Theme */
    .train-hero {
        position: fixed;
        top: 0;
        left: 0;
        height: 100vh;
        width: 100vw;
        background: linear-gradient(rgba(44,62,80,0.3), rgba(44,62,80,0.4)), 
                    url('https://images.unsplash.com/photo-1544620347-c4fd4a3d5957') no-repeat center center/cover;
        z-index: -1;
        overflow: hidden;
    }

    .train-hero::before {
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
        margin-bottom: 25px;
        font-size: 1.1rem;
        text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.5);
        padding: 10px 20px;
        background: rgba(255, 255, 255, 0.1);
        backdrop-filter: blur(10px);
        border-radius: 15px;
        display: inline-block;
        margin-left: 50%;
        transform: translateX(-50%);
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
        position: relative;
    }

    .table tbody tr {
        background: rgba(255, 255, 255, 0.9);
        transition: all 0.3s ease;
        cursor: pointer;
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

    .train-logo {
        width: 40px;
        height: 40px;
        object-fit: contain;
        margin-right: 12px;
        border-radius: 8px;
        box-shadow: 0 3px 10px rgba(0, 0, 0, 0.1);
    }

    .train-info {
        display: flex;
        align-items: center;
        font-weight: 500;
    }

    .train-info span {
        color: var(--dark-color);
        font-weight: 600;
    }

    .train-number {
        background: var(--gradient-success);
        color: white;
        padding: 4px 12px;
        border-radius: 15px;
        font-weight: 600;
        font-size: 0.85rem;
        display: inline-block;
        box-shadow: 0 3px 10px rgba(67, 233, 123, 0.3);
    }

    .station-badge {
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

    .no-trains {
        text-align: center;
        padding: 40px;
        color: #666;
        font-size: 1.1rem;
    }

    .no-trains i {
        font-size: 3rem;
        color: #ddd;
        margin-bottom: 15px;
        display: block;
    }

    /* Click Effect */
    .clickable-row:hover {
        background: linear-gradient(135deg, rgba(67, 233, 123, 0.1) 0%, rgba(79, 172, 254, 0.1) 100%);
        cursor: pointer;
    }

    .clickable-row:active {
        transform: scale(0.98);
    }

    /* Form hidden */
    .train-form {
        display: none;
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

        .train-logo {
            width: 30px;
            height: 30px;
            margin-right: 8px;
        }

        .search-info {
            font-size: 1rem;
            padding: 8px 15px;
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

        .train-info {
            flex-direction: column;
            align-items: flex-start;
            gap: 5px;
        }

        .train-logo {
            width: 25px;
            height: 25px;
        }
    }

    /* Loading Animation */
    tbody tr {
        opacity: 0;
        transform: translateY(20px);
        transition: all 0.5s ease;
        animation: fadeInUp 0.6s ease-out forwards;
    }

    tbody tr:nth-child(1) { animation-delay: 0.1s; }
    tbody tr:nth-child(2) { animation-delay: 0.2s; }
    tbody tr:nth-child(3) { animation-delay: 0.3s; }
    tbody tr:nth-child(4) { animation-delay: 0.4s; }
    tbody tr:nth-child(5) { animation-delay: 0.5s; }

    @keyframes fadeInUp {
        to {
            opacity: 1;
            transform: translateY(0);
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

<div class="train-hero">
    <!-- Floating Elements -->
    <div class="floating-elements">
        <div class="floating-icon"><i class="fas fa-train"></i></div>
        <div class="floating-icon"><i class="fas fa-subway"></i></div>
        <div class="floating-icon"><i class="fas fa-route"></i></div>
        <div class="floating-icon"><i class="fas fa-map-marker-alt"></i></div>
        <div class="floating-icon"><i class="fas fa-clock"></i></div>
    </div>
</div>

<div class="container">
    <h3 class="page-title">
        <i class="fas fa-search"></i>
        Train Search Results
    </h3>

    <%
        String departure = request.getParameter("departure");
        String arrival = request.getParameter("arrival");
        String dateStr = request.getParameter("travelDate");
    %>

    <% if (departure != null || arrival != null || dateStr != null) { %>
    <div class="search-info">
        <i class="fas fa-route me-2"></i>
        <strong>Search Criteria:</strong>
        <% if (departure != null && !departure.trim().isEmpty()) { %>
            <span class="ms-2"><i class="fas fa-arrow-right"></i> From: <%= departure %></span>
        <% } %>
        <% if (arrival != null && !arrival.trim().isEmpty()) { %>
            <span class="ms-2"><i class="fas fa-arrow-left"></i> To: <%= arrival %></span>
        <% } %>
        <% if (dateStr != null && !dateStr.trim().isEmpty()) { %>
            <span class="ms-2"><i class="fas fa-calendar-alt"></i> <%= dateStr %></span>
        <% } %>
    </div>
    <% } %>
    
    <div class="table-container">
        <div class="table-responsive">
            <table class="table table-hover">
                <thead class="table-dark text-center">
                    <tr>
                        <th><i class="fas fa-hashtag me-2"></i>ID</th>
                        <th><i class="fas fa-train me-2"></i>Train</th>
                        <th><i class="fas fa-ticket-alt me-2"></i>Train No</th>
                        <th><i class="fas fa-arrow-right me-2"></i>Departure</th>
                        <th><i class="fas fa-arrow-left me-2"></i>Arrival</th>
                        <th><i class="fas fa-calendar-alt me-2"></i>Travel Date</th>
                        <th><i class="fas fa-clock me-2"></i>Departure Time</th>
                        <th><i class="fas fa-clock me-2"></i>Arrival Time</th>
                        <th><i class="fas fa-rupee-sign me-2"></i>Price</th>
                    </tr>
                </thead>
                <tbody>
                <%
                    java.sql.Date travelDate = null;
                    if (dateStr != null && !dateStr.isEmpty()) {
                        travelDate = java.sql.Date.valueOf(dateStr);
                    }

                    TrainDao tdao = new TrainDao();
                    ResultSet rs = null;
                    boolean found = false;

                    if (travelDate != null) {
                        rs = tdao.searchTrains(departure, arrival, travelDate);
                    } else {
                        rs = tdao.searchAllTrains(departure, arrival);
                    }

                    while (rs != null && rs.next()) {
                        found = true;
                        int trainId = rs.getInt("ID");
                        String trainName = rs.getString("TRAIN_NAME");
                        String trainNo = rs.getString("TRAIN_NO");
                        String dep = rs.getString("DEPARTURE");
                        String arr = rs.getString("ARRIVAL");
                        java.sql.Date tDate = rs.getDate("TRAVEL_DATE");
                        java.sql.Time depTime = rs.getTime("DEPARTURE_TIME");
                        java.sql.Time arrTime = rs.getTime("ARRIVAL_TIME");
                        double price = rs.getDouble("TICKET_PRICE");
                        String logo = rs.getString("URL");
                %>
                    <tr class="clickable-row" onclick="submitTrainBooking(<%=trainId%>);">
                        <form id="cartForm<%=trainId%>" class="train-form" action="TrainBookingServe" method="post">
                            <input type="hidden" name="trainId" value="<%=trainId%>">
                            <input type="hidden" name="price" value="<%=price%>">
                            <input type="hidden" name="trainName" value="<%=trainName%>">
                            <input type="hidden" name="trainNo" value="<%=trainNo%>">
                            <input type="hidden" name="departure" value="<%=dep%>">
                            <input type="hidden" name="arrival" value="<%=arr%>">
                            <input type="hidden" name="travelDate" value="<%=tDate%>">
                            <input type="hidden" name="departureTime" value="<%=depTime%>">
                            <input type="hidden" name="arrivalTime" value="<%=arrTime%>">
                            <input type="hidden" name="trainLogo" value="<%=logo%>">
                        </form>
                        
                        <td class="text-center"><%=trainId%></td>
                        <td>
                            <div class="train-info">
                                <img src="<%=logo%>" alt="logo" class="train-logo" 
                                     onerror="this.src='https://images.unsplash.com/photo-1568564320883-3f0a6e14555b?auto=format&fit=crop&w=100&q=80'">
                                <span><%=trainName%></span>
                            </div>
                        </td>
                        <td class="text-center">
                            <span class="train-number"><%=trainNo%></span>
                        </td>
                        <td>
                            <span class="station-badge"><%=dep%></span>
                        </td>
                        <td>
                            <span class="station-badge"><%=arr%></span>
                        </td>
                        <td class="text-center">
                            <span class="date-time"><%=tDate%></span>
                        </td>
                        <td class="text-center">
                            <span class="date-time"><%=depTime%></span>
                        </td>
                        <td class="text-center">
                            <span class="date-time"><%=arrTime%></span>
                        </td>
                        <td class="text-center">
                            <span class="price-badge">₹<%= String.format("%.2f", price) %></span>
                        </td>
                    </tr>
                <%
                    }

                    if (!found) {
                %>
                    <tr>
                        <td colspan="9" class="no-trains">
                            <i class="fas fa-train"></i>
                            <div>No trains found matching your criteria!</div>
                            <small class="text-muted">Please try different search parameters or check back later.</small>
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
// Train booking submission
function submitTrainBooking(trainId) {
    const form = document.getElementById('cartForm' + trainId);
    if (form) {
        // Add loading state
        const row = form.closest('tr');
        row.style.opacity = '0.7';
        row.style.pointerEvents = 'none';
        
        // Add a small delay for visual feedback
        setTimeout(() => {
            form.submit();
        }, 300);
    }
}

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

// Add click effect to table rows
document.addEventListener('DOMContentLoaded', function() {
    const rows = document.querySelectorAll('.clickable-row');
    rows.forEach(row => {
        row.addEventListener('mouseenter', function() {
            this.style.transform = 'scale(1.01)';
        });
        
        row.addEventListener('mouseleave', function() {
            this.style.transform = 'scale(1)';
        });
    });
});

// Add ripple effect to clickable rows
document.addEventListener('DOMContentLoaded', function() {
    const rows = document.querySelectorAll('.clickable-row');
    rows.forEach(row => {
        row.addEventListener('click', function(e) {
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
                background: rgba(67, 233, 123, 0.3);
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
