<%@ page import="java.sql.*" %>
<%@ page import="MASTER.Dao.FlightDao" %>
<%@ page import="MASTER.Utilities.ConnectionUtilities" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Search Flights - Tripzy</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet"/>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600;700&display=swap" rel="stylesheet">
<style>
    :root {
        --primary-color: #ff6b6b;
        --secondary-color: #4ecdc4;
        --accent-color: #45b7d1;
        --dark-color: #2c3e50;
        --gradient-primary: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        --gradient-accent: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
        --gradient-flight: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        --gradient-success: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
    }

    body {
        font-family: 'Poppins', sans-serif;
        margin: 0;
        padding: 0;
        background-color: #f8f9fa;
        height: 100vh;
        overflow: hidden;
    }
    
    .flight-hero {
        position: fixed;
        top: 0;
        left: 0;
        height: 100vh;
        width: 100vw;
        background: linear-gradient(rgba(44,62,80,0.4), rgba(44,62,80,0.5)), 
                    url('https://images.unsplash.com/photo-1436491865332-7a61a109cc05') no-repeat center center/cover;
        display: flex;
        align-items: center;
        justify-content: center;
        z-index: 1;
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
        color: rgba(255, 255, 255, 0.06);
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
    
    .form-container {
        background: rgba(255, 255, 255, 0.96);
        border-radius: 20px;
        box-shadow: 0 20px 50px rgba(0, 0, 0, 0.15);
        padding: 35px 30px 30px 30px;
        width: 100%;
        max-width: 500px;
        margin: auto;
        text-align: center;
        position: relative;
        z-index: 2;
        backdrop-filter: blur(16px);
        border: 1px solid rgba(255, 255, 255, 0.2);
        transition: all 0.3s ease;
    }

    .form-container:hover {
        box-shadow: 0 25px 60px rgba(0, 0, 0, 0.2);
        transform: translateY(-3px);
    }

    .form-container h2 {
        font-size: 2rem;
        font-weight: 700;
        margin-bottom: 25px;
        background: var(--gradient-flight);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 12px;
    }

    .flight-icon {
        font-size: 2rem;
        color: var(--secondary-color);
    }

    .form-label {
        font-weight: 600;
        color: var(--dark-color);
        font-size: 0.95rem;
        display: flex;
        align-items: center;
        gap: 8px;
        margin-bottom: 8px;
        text-align: left;
    }

    .form-label i {
        color: var(--accent-color);
        font-size: 0.9rem;
        width: 16px;
    }

    .form-control {
        border-radius: 12px;
        padding: 14px 16px;
        border: 2px solid #e9ecef;
        font-size: 0.95rem;
        transition: all 0.3s ease;
        background: rgba(255, 255, 255, 0.9);
        margin-bottom: 20px;
        font-family: 'Poppins', sans-serif;
    }

    .form-control:focus {
        border-color: var(--accent-color);
        box-shadow: 0 0 0 0.15rem rgba(79, 172, 254, 0.25);
        background: white;
        transform: translateY(-1px);
        outline: none;
    }

    .form-control:hover {
        border-color: #c0c4c7;
        background: white;
    }

    .form-control option {
        padding: 10px;
        background: white;
        color: var(--dark-color);
    }

    .btn-primary {
        background: var(--gradient-flight);
        border: none;
        border-radius: 30px;
        padding: 15px 0;
        font-weight: 700;
        font-size: 1.1rem;
        transition: all 0.3s ease;
        box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
        position: relative;
        overflow: hidden;
        width: 100%;
        margin-top: 15px;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
    }

    .btn-primary::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
        transition: left 0.5s;
    }

    .btn-primary:hover::before {
        left: 100%;
    }

    .btn-primary:hover {
        background: var(--gradient-accent);
        box-shadow: 0 12px 35px rgba(102, 126, 234, 0.4);
        transform: translateY(-3px);
        color: white;
    }

    /* Form Layout */
    .mb-3 {
        margin-bottom: 1.2rem;
        text-align: left;
    }

    /* Enhanced Input Focus Effects */
    .input-group {
        position: relative;
        margin-bottom: 20px;
    }

    .input-group:focus-within .form-label {
        color: var(--accent-color);
        transform: translateY(-2px);
    }

    /* Loading Animation */
    .btn-loading {
        pointer-events: none;
        opacity: 0.8;
    }

    .btn-loading .spinner {
        width: 18px;
        height: 18px;
        border: 2px solid rgba(255,255,255,0.3);
        border-left: 2px solid white;
        border-radius: 50%;
        animation: spin 1s linear infinite;
    }

    @keyframes spin {
        0% { transform: rotate(0deg); }
        100% { transform: rotate(360deg); }
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        .form-container {
            max-width: 95vw;
            padding: 25px 20px;
        }

        .form-container h2 {
            font-size: 1.7rem;
            margin-bottom: 20px;
        }

        .floating-icon {
            display: none;
        }

        .form-control {
            padding: 12px 14px;
        }
    }

    @media (max-width: 480px) {
        .form-container {
            padding: 20px 15px;
        }

        .form-container h2 {
            font-size: 1.5rem;
        }

        .form-control {
            font-size: 0.9rem;
            padding: 10px 12px;
        }
    }

    /* Custom Select Arrow */
    .form-control.form-select {
        background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3e%3cpath fill='none' stroke='%23343a40' stroke-linecap='round' stroke-linejoin='round' stroke-width='2' d='m1 6 7 7 7-7'/%3e%3c/svg%3e");
        background-repeat: no-repeat;
        background-position: right 0.75rem center;
        background-size: 16px 12px;
    }

    /* Date Input Enhancement */
    input[type="date"] {
        position: relative;
    }

    input[type="date"]::-webkit-calendar-picker-indicator {
        background-image: url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24"><path fill="%2345b7d1" d="M19 3h-1V1h-2v2H8V1H6v2H5c-1.11 0-1.99.9-1.99 2L3 19c0 1.1.89 2 2 2h14c1.1 0 2-.9 2-2V5c0-1.1-.9-2-2-2zm0 16H5V8h14v11zM7 10h5v5H7z"/></svg>');
        cursor: pointer;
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
        <div class="floating-icon"><i class="fas fa-route"></i></div>
    </div>

    <div class="form-container">
        <h2>
            <i class="fas fa-search-location flight-icon"></i>
            Search Flights
        </h2>
        
        <form action="SearchFlightResult.jsp" method="get" id="flightSearchForm">
            <!-- ORIGIN -->
            <div class="input-group">
                <label for="origin" class="form-label">
                    <i class="fas fa-plane-departure"></i> From (Origin)
                </label>
                <select class="form-control form-select" id="origin" name="origin" required>
                    <option value="">-- Select Origin Airport --</option>
                    <%
                        try {
                            FlightDao fdao = new FlightDao();
                            ResultSet rs = fdao.getAllFlights();
                            java.util.Set<String> origins = new java.util.LinkedHashSet<>();
                            while (rs.next()) {
                                String origin = rs.getString("ORIGIN");
                                if (origin != null && !origins.contains(origin)) {
                                    origins.add(origin);
                    %>
                        <option value="<%= origin %>"><%= origin %></option>
                    <%
                                }
                            }
                            rs.close();
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    %>
                </select>
            </div>

            <!-- DESTINATION -->
            <div class="input-group">
                <label for="destination" class="form-label">
                    <i class="fas fa-plane-arrival"></i> To (Destination)
                </label>
                <select class="form-control form-select" id="destination" name="destination" required>
                    <option value="">-- Select Destination Airport --</option>
                    <%
                        try {
                            FlightDao fdao = new FlightDao();
                            ResultSet rs = fdao.getAllFlights();
                            java.util.Set<String> dests = new java.util.LinkedHashSet<>();
                            while (rs.next()) {
                                String dest = rs.getString("DESTINATION");
                                if (dest != null && !dests.contains(dest)) {
                                    dests.add(dest);
                    %>
                        <option value="<%= dest %>"><%= dest %></option>
                    <%
                                }
                            }
                            rs.close();
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    %>
                </select>
            </div>

            <!-- DATE -->
            <div class="input-group">
                <label for="flightDate" class="form-label">
                    <i class="fas fa-calendar-alt"></i> Departure Date
                </label>
                <input type="date" class="form-control" id="flightDate" name="flightDate" 
                       min="<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date()) %>">
            </div>

            <button type="submit" class="btn btn-primary" id="searchBtn">
                <i class="fas fa-search"></i>
                <span>Search Flights</span>
            </button>
        </form>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>

<script>
document.addEventListener('DOMContentLoaded', function() {
    const form = document.getElementById('flightSearchForm');
    const searchBtn = document.getElementById('searchBtn');
    const originSelect = document.getElementById('origin');
    const destSelect = document.getElementById('destination');
    
    // Enhanced form submission with loading state
    form.addEventListener('submit', function(e) {
        // Validate that origin and destination are different
        if (originSelect.value && destSelect.value && originSelect.value === destSelect.value) {
            e.preventDefault();
            alert('Origin and destination cannot be the same!');
            return;
        }
        
        // Add loading state
        searchBtn.classList.add('btn-loading');
        searchBtn.innerHTML = '<div class="spinner"></div><span>Searching Flights...</span>';
    });
    
    // Add focus effects to form inputs
    const inputs = document.querySelectorAll('.form-control');
    inputs.forEach(input => {
        input.addEventListener('focus', function() {
            this.closest('.input-group').style.transform = 'translateY(-1px)';
        });
        
        input.addEventListener('blur', function() {
            this.closest('.input-group').style.transform = 'translateY(0)';
        });
    });
    
    // Add change effect for selects
    const selects = document.querySelectorAll('select');
    selects.forEach(select => {
        select.addEventListener('change', function() {
            if (this.value) {
                this.style.color = 'var(--dark-color)';
                this.style.fontWeight = '500';
            }
        });
    });
    
    // Auto-filter destination based on origin selection
    originSelect.addEventListener('change', function() {
        const selectedOrigin = this.value;
        Array.from(destSelect.options).forEach(option => {
            if (option.value === selectedOrigin) {
                option.style.display = 'none';
            } else {
                option.style.display = 'block';
            }
        });
        
        // Reset destination if it matches origin
        if (destSelect.value === selectedOrigin) {
            destSelect.value = '';
        }
    });
    
    // Set minimum date to today
    const dateInput = document.getElementById('flightDate');
    const today = new Date().toISOString().split('T')[0];
    dateInput.setAttribute('min', today);
    
    // Add ripple effect to button
    searchBtn.addEventListener('click', function(e) {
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
        
        this.appendChild(ripple);
        setTimeout(() => ripple.remove(), 600);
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
