<%@ page import="java.sql.*" %>
<%@ page import="MASTER.Utilities.ConnectionUtilities" %>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Search Tour Packages - Tripzy</title>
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
        --gradient-tour: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    }

    body {
        font-family: 'Poppins', sans-serif;
        margin: 0;
        padding: 0;
        background-color: #f8f9fa;
        height: 100vh;
        overflow: hidden;
    }
    
    .search-hero {
        position: fixed;
        top: 0;
        left: 0;
        height: 100vh;
        width: 100vw;
        background: linear-gradient(rgba(44,62,80,0.4), rgba(44,62,80,0.5)), url('https://images.unsplash.com/photo-1506744038136-46273834b3fb') no-repeat center center/cover;
        display: flex;
        align-items: center;
        justify-content: center;
        z-index: 1;
        overflow: hidden;
    }
    
    .search-hero::before {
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
        max-width: 450px;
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
        font-size: 1.9rem;
        font-weight: 700;
        margin-bottom: 25px;
        background: var(--gradient-tour);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
    }

    .form-label {
        font-weight: 600;
        color: var(--dark-color);
        font-size: 0.9rem;
        display: flex;
        align-items: center;
        gap: 8px;
        margin-bottom: 8px;
        text-align: left;
    }

    .form-label i {
        color: var(--accent-color);
        font-size: 0.9rem;
    }

    .form-control {
        border-radius: 12px;
        padding: 12px 14px;
        border: 1.5px solid #e9ecef;
        font-size: 0.95rem;
        transition: all 0.3s ease;
        background: rgba(255, 255, 255, 0.9);
        margin-bottom: 18px;
    }

    .form-control:focus {
        border-color: var(--accent-color);
        box-shadow: 0 0 0 0.15rem rgba(79, 172, 254, 0.25);
        background: white;
        transform: translateY(-1px);
    }

    .form-control:hover {
        border-color: #c0c4c7;
    }

    .btn-primary {
        background: var(--gradient-tour);
        border: none;
        border-radius: 25px;
        padding: 12px 0;
        font-weight: 600;
        font-size: 1rem;
        transition: all 0.3s ease;
        box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
        position: relative;
        overflow: hidden;
        width: 100%;
        margin-top: 10px;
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
    }

    /* Form Layout */
    .mb-3 {
        margin-bottom: 1rem;
        text-align: left;
    }

    /* Search Icon in Title */
    .search-icon {
        font-size: 1.8rem;
        color: var(--secondary-color);
    }

    @media (max-width: 768px) {
        .form-container {
            max-width: 95vw;
            padding: 25px 20px;
        }

        .form-container h2 {
            font-size: 1.6rem;
            margin-bottom: 20px;
        }

        .floating-icon {
            display: none;
        }
    }

    @media (max-width: 480px) {
        .form-container {
            padding: 20px 15px;
        }

        .form-container h2 {
            font-size: 1.4rem;
        }

        .form-control {
            padding: 10px 12px;
            font-size: 0.9rem;
        }
    }

    /* Loading animation */
    .btn-loading {
        pointer-events: none;
        opacity: 0.7;
    }

    .btn-loading::after {
        content: '';
        width: 16px;
        height: 16px;
        border: 2px solid rgba(255,255,255,0.3);
        border-left: 2px solid white;
        border-radius: 50%;
        animation: spin 1s linear infinite;
        margin-left: 8px;
    }

    @keyframes spin {
        0% { transform: rotate(0deg); }
        100% { transform: rotate(360deg); }
    }

    /* Custom select styling */
    .form-control option {
        padding: 8px;
        background: white;
        color: var(--dark-color);
    }

    .form-control option:hover {
        background: var(--accent-color);
        color: white;
    }
</style>
<script>
    // Enhanced form submission with loading state
    document.addEventListener('DOMContentLoaded', function() {
        const form = document.querySelector('form');
        const submitBtn = document.querySelector('.btn-primary');
        
        form.addEventListener('submit', function() {
            submitBtn.classList.add('btn-loading');
            submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Searching Tours...';
        });
        
        // Add focus effects to form inputs
        const inputs = document.querySelectorAll('.form-control');
        inputs.forEach(input => {
            input.addEventListener('focus', function() {
                this.parentElement.style.transform = 'translateY(-1px)';
            });
            
            input.addEventListener('blur', function() {
                this.parentElement.style.transform = 'translateY(0)';
            });
        });
    });
</script>
</head>
<body>
<div class="search-hero">
    <!-- Floating Elements -->
    <div class="floating-elements">
        <div class="floating-icon"><i class="fas fa-route"></i></div>
        <div class="floating-icon"><i class="fas fa-map-marked-alt"></i></div>
        <div class="floating-icon"><i class="fas fa-compass"></i></div>
        <div class="floating-icon"><i class="fas fa-plane-departure"></i></div>
        <div class="floating-icon"><i class="fas fa-suitcase-rolling"></i></div>
        <div class="floating-icon"><i class="fas fa-globe-americas"></i></div>
    </div>

    <div class="form-container">
        <h2><i class="fas fa-search search-icon me-2"></i>Search Tour Packages</h2>
        
        <form action="SearchTourResult.jsp" method="get">
            <!-- DESTINATION -->
            <div class="mb-3">
                <label for="destination" class="form-label">
                    <i class="fas fa-map-marker-alt"></i> Destination
                </label>
                <select class="form-control" id="destination" name="destination">
                    <option value="">-- Select Destination --</option>
                    <%
                        try {
                            Connection con = new ConnectionUtilities().getconn();
                            Statement st = con.createStatement();
                            ResultSet rs = st.executeQuery("SELECT DISTINCT location FROM tours WHERE location IS NOT NULL ORDER BY location");
                            while (rs.next()) {
                    %>
                        <option value="<%= rs.getString("location") %>"><%= rs.getString("location") %></option>
                    <%
                            }
                            rs.close();
                            st.close();
                            con.close();
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    %>
                </select>
            </div>

            <!-- CATEGORY -->
            <div class="mb-3">
                <label for="category" class="form-label">
                    <i class="fas fa-tags"></i> Category
                </label>
                <select class="form-control" id="category" name="category">
                    <option value="">-- Select Category --</option>
                    <%
                        try {
                        	Connection con = new ConnectionUtilities().getconn(); // ✅ Correct (capital C)
                            Statement st = con.createStatement();
                            ResultSet rs = st.executeQuery("SELECT DISTINCT category FROM tours WHERE category IS NOT NULL ORDER BY category");
                            while (rs.next()) {
                    %>
                        <option value="<%= rs.getString("category") %>"><%= rs.getString("category") %></option>
                    <%
                            }
                            rs.close();
                            st.close();
                            con.close();
                        } catch (Exception e) {
                            e.printStackTrace();
                        }
                    %>
                </select>
            </div>

            <!-- DURATION -->
            <div class="mb-3">
                <label for="duration" class="form-label">
                    <i class="fas fa-calendar-alt"></i> Duration (days)
                </label>
                <select class="form-control" id="duration" name="duration">
                    <option value="">-- Select Duration --</option>
                    <option value="1-3">1-3 days</option>
                    <option value="4-7">4-7 days</option>
                    <option value="8-15">8-15 days</option>
                    <option value="16+">16+ days</option>
                </select>
            </div>

            <!-- PRICE RANGE -->
            <div class="mb-3">
                <label for="priceRange" class="form-label">
                    <i class="fas fa-rupee-sign"></i> Price Range
                </label>
                <select class="form-control" id="priceRange" name="priceRange">
                    <option value="">-- Select Price Range --</option>
                    <option value="0-10000">Under ₹10,000</option>
                    <option value="10000-25000">₹10,000 - ₹25,000</option>
                    <option value="25000-50000">₹25,000 - ₹50,000</option>
                    <option value="50000+">Above ₹50,000</option>
                </select>
            </div>

            <button type="submit" class="btn btn-primary">
                <i class="fas fa-search me-2"></i>Search Tour Packages
            </button>
        </form>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
</body>
</html>
