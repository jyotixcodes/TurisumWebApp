<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.Statement"%>
<%@page import="MASTER.Utilities.ConnectionUtilities"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Hotel Details - Tripzy</title>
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
        --gradient-danger: linear-gradient(135deg, #ff416c 0%, #ff4b2b 100%);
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
        background: #f8f9fa;
        height: 100vh;
    }

    /* Background Hero - Hotel Theme */
    .hotel-hero {
        position: relative;
        height: 100vh;
        background: linear-gradient(rgba(44,62,80,0.4), rgba(44,62,80,0.5)), 
                    url('https://images.unsplash.com/photo-1564501049412-61c2a3083791') no-repeat center center/cover;
        display: flex;
        justify-content: center;
        align-items: center;
        flex-direction: column;
        color: white;
        text-align: center;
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
        padding: 35px 30px;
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

    .form-container::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
        transition: left 0.5s;
        z-index: -1;
    }

    .form-container:hover::before {
        left: 100%;
    }

    .form-container:hover {
        box-shadow: 0 25px 60px rgba(0, 0, 0, 0.2);
        transform: translateY(-5px);
    }

    .hotel-icon {
        width: 75px;
        height: 75px;
        background: var(--gradient-danger);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto 20px;
        font-size: 2.2rem;
        color: white;
        box-shadow: 0 10px 30px rgba(255, 65, 108, 0.3);
        transition: all 0.4s ease;
    }

    .hotel-icon:hover {
        transform: scale(1.1);
        box-shadow: 0 15px 40px rgba(255, 65, 108, 0.4);
        animation: pulse 2s infinite;
    }

    @keyframes pulse {
        0% { box-shadow: 0 10px 30px rgba(255, 65, 108, 0.3); }
        50% { box-shadow: 0 15px 40px rgba(255, 65, 108, 0.6); }
        100% { box-shadow: 0 10px 30px rgba(255, 65, 108, 0.3); }
    }

    .form-container h2 {
        font-size: 1.9rem;
        font-weight: 700;
        margin-bottom: 25px;
        background: var(--gradient-danger);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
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

    .form-control, .form-select {
        border-radius: 12px;
        padding: 12px 14px;
        border: 1.5px solid #e9ecef;
        font-size: 0.95rem;
        transition: all 0.3s ease;
        background: rgba(255, 255, 255, 0.9);
        margin-bottom: 18px;
    }

    .form-control:focus, .form-select:focus {
        border-color: var(--accent-color);
        box-shadow: 0 0 0 0.15rem rgba(79, 172, 254, 0.25);
        background: white;
        transform: translateY(-1px);
    }

    .form-control:hover, .form-select:hover {
        border-color: #c0c4c7;
    }

    .btn-danger {
        background: var(--gradient-danger);
        border: none;
        border-radius: 25px;
        padding: 14px 0;
        font-weight: 600;
        font-size: 1.05rem;
        transition: all 0.3s ease;
        box-shadow: 0 8px 25px rgba(255, 65, 108, 0.3);
        position: relative;
        overflow: hidden;
        width: 100%;
        margin: 15px 0;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .btn-danger::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
        transition: left 0.5s;
    }

    .btn-danger:hover::before {
        left: 100%;
    }

    .btn-danger:hover {
        background: linear-gradient(135deg, #ff3860 0%, #ff1744 100%);
        box-shadow: 0 12px 35px rgba(255, 65, 108, 0.4);
        transform: translateY(-3px);
    }

    .btn-secondary {
        background: transparent;
        border: 2px solid var(--accent-color);
        border-radius: 25px;
        padding: 12px 0;
        font-weight: 600;
        font-size: 0.95rem;
        transition: all 0.3s ease;
        width: 100%;
        margin: 8px 0;
        color: var(--accent-color);
        position: relative;
        overflow: hidden;
    }

    .btn-secondary::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(79, 172, 254, 0.1), transparent);
        transition: left 0.5s;
    }

    .btn-secondary:hover::before {
        left: 100%;
    }

    .btn-secondary:hover {
        background: var(--gradient-accent);
        color: white;
        border-color: transparent;
        box-shadow: 0 8px 25px rgba(79, 172, 254, 0.3);
        transform: translateY(-2px);
    }

    /* Warning Message */
    .warning-message {
        background: rgba(255, 193, 7, 0.15);
        border: 1px solid rgba(255, 193, 7, 0.3);
        border-radius: 12px;
        padding: 15px;
        margin-bottom: 20px;
        color: #856404;
        font-size: 0.85rem;
        text-align: left;
    }

    .warning-message i {
        color: #ffc107;
        margin-right: 8px;
    }

    /* Enhanced Select Styling */
    .form-select {
        cursor: pointer;
    }

    .form-select option {
        padding: 8px;
        background: white;
        color: var(--dark-color);
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        .form-container {
            max-width: 95vw;
            padding: 25px 20px;
        }

        .form-container h2 {
            font-size: 1.6rem;
            margin-bottom: 20px;
        }

        .hotel-icon {
            width: 65px;
            height: 65px;
            font-size: 2rem;
            margin-bottom: 15px;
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

        .form-control, .form-select {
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
</style>
<script type="text/javascript">
window.onload = function() {
    const urlParams = new URLSearchParams(window.location.search);
    if (urlParams.get('success') === '1') {
        alert("Hotel Deleted successfully!");
    }
}

// Enhanced form submission with loading state and confirmation
document.addEventListener('DOMContentLoaded', function() {
    const deleteForm = document.querySelector('form[action="HotelDetailsDeleteServe"]');
    
    if (deleteForm) {
        deleteForm.addEventListener('submit', function(e) {
            e.preventDefault();
            
            const hotelName = document.getElementById('hotel_name').value;
            const location = document.getElementById('location').value;
            
            if (hotelName && location) {
                const confirmDelete = confirm(`⚠️ Are you sure you want to delete "${hotelName}" in ${location}?\n\nThis action cannot be undone!`);
                
                if (confirmDelete) {
                    const submitBtn = this.querySelector('button[type="submit"]');
                    submitBtn.classList.add('btn-loading');
                    submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Deleting Hotel...';
                    
                    // Submit the form
                    this.submit();
                }
            }
        });
    }
    
    // Add focus effects to form inputs
    const inputs = document.querySelectorAll('.form-control, .form-select');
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

<div class="hotel-hero">
    <!-- Floating Elements -->
    <div class="floating-elements">
        <div class="floating-icon"><i class="fas fa-hotel"></i></div>
        <div class="floating-icon"><i class="fas fa-bed"></i></div>
        <div class="floating-icon"><i class="fas fa-key"></i></div>
        <div class="floating-icon"><i class="fas fa-concierge-bell"></i></div>
        <div class="floating-icon"><i class="fas fa-building"></i></div>
    </div>

    <div class="form-container">
        <div class="hotel-icon">
            <i class="fas fa-trash-alt"></i>
        </div>
        
        <h2>Delete Hotel Details</h2>

        <!-- Warning Message -->
        <div class="warning-message">
            <i class="fas fa-exclamation-triangle"></i>
            <strong>Warning:</strong> This action will permanently delete the selected hotel from the database. This cannot be undone.
        </div>

        <!-- Hotel Delete Form -->
        <form method="post" action="HotelDetailsDeleteServe">
            <div class="mb-3 text-start">
                <label class="form-label" for="hotel_name">
                    <i class="fas fa-hotel"></i> Hotel Name *
                </label>
                <select class="form-select" id="hotel_name" name="hotel_name" required>
                    <option value="">-- Select Hotel to Delete --</option>
                    <%
                        try {
                            Connection con = new ConnectionUtilities().getconn();
                            Statement st = con.createStatement();
                            ResultSet rs = st.executeQuery("SELECT DISTINCT hotel_name FROM HOTELS ORDER BY hotel_name");
                            while (rs.next()) {
                    %>
                        <option value="<%= rs.getString("hotel_name") %>"><%= rs.getString("hotel_name") %></option>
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

            <div class="mb-3 text-start">
                <label class="form-label" for="location">
                    <i class="fas fa-map-marker-alt"></i> Location *
                </label>
                <select class="form-select" id="location" name="location" required>
                    <option value="">-- Select Location --</option>
                    <%
                        try {
                            Connection con = new ConnectionUtilities().getconn();
                            Statement st = con.createStatement();
                            ResultSet rs = st.executeQuery("SELECT DISTINCT location FROM HOTELS ORDER BY location");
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

            <button type="submit" class="btn btn-danger">
                <i class="fas fa-trash-alt me-2"></i>Delete Hotel
            </button>
        </form>

        <form action="HotelList.jsp">
            <button type="submit" class="btn btn-secondary">
                <i class="fas fa-list me-2"></i>View Hotel List
            </button>
        </form>

        <form action="HotelDetailsAdd.jsp">
            <button type="submit" class="btn btn-secondary">
                <i class="fas fa-plus-circle me-2"></i>Add New Hotel
            </button>
        </form>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
</body>
</html>
