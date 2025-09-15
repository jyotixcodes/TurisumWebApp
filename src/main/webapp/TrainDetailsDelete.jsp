<%@ page import="java.sql.*" %>
<%@ page import="MASTER.Utilities.ConnectionUtilities" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Train - Tripzy</title>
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
        --gradient-danger: linear-gradient(135deg, #ff416c 0%, #ff4b2b 100%);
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

    /* Background Hero - Modern Train Station */
    .train-hero {
        position: relative;
        height: 100vh;
        background: linear-gradient(rgba(44,62,80,0.4), rgba(44,62,80,0.5)), 
                    url('https://images.unsplash.com/photo-1544620347-c4fd4a3d5957') no-repeat center center/cover;
        display: flex;
        justify-content: center;
        align-items: center;
        flex-direction: column;
        color: white;
        text-align: center;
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
        padding: 30px;
        width: 100%;
        max-width: 500px;
        margin: auto;
        text-align: center;
        position: relative;
        z-index: 2;
        backdrop-filter: blur(16px);
        border: 1px solid rgba(255, 255, 255, 0.2);
        max-height: 90vh;
        overflow-y: auto;
        transition: all 0.3s ease;
    }

    .form-container:hover {
        box-shadow: 0 25px 60px rgba(0, 0, 0, 0.2);
        transform: translateY(-3px);
    }

    .train-icon {
        width: 70px;
        height: 70px;
        background: var(--gradient-danger);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto 15px;
        font-size: 2rem;
        color: white;
        box-shadow: 0 8px 25px rgba(255, 65, 108, 0.3);
        transition: all 0.4s ease;
    }

    .train-icon:hover {
        transform: scale(1.05);
        box-shadow: 0 12px 35px rgba(255, 65, 108, 0.4);
    }

    .form-container h2 {
        font-size: 1.8rem;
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

    .form-control {
        border-radius: 12px;
        padding: 10px 14px;
        border: 1.5px solid #e9ecef;
        font-size: 0.9rem;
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

    .btn-danger {
        background: var(--gradient-danger);
        border: none;
        border-radius: 25px;
        padding: 12px 0;
        font-weight: 600;
        font-size: 1rem;
        transition: all 0.3s ease;
        box-shadow: 0 8px 25px rgba(255, 65, 108, 0.3);
        position: relative;
        overflow: hidden;
        width: 100%;
        margin-top: 10px;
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

    .btn-outline-primary {
        background: transparent;
        border: 2px solid var(--accent-color);
        border-radius: 25px;
        padding: 10px 0;
        font-weight: 600;
        font-size: 0.9rem;
        transition: all 0.3s ease;
        width: 100%;
        margin: 8px 0;
        color: var(--accent-color);
        position: relative;
        overflow: hidden;
    }

    .btn-outline-primary::before {
        content: '';
        position: absolute;
        top: 0;
        left: -100%;
        width: 100%;
        height: 100%;
        background: linear-gradient(90deg, transparent, rgba(79, 172, 254, 0.1), transparent);
        transition: left 0.5s;
    }

    .btn-outline-primary:hover::before {
        left: 100%;
    }

    .btn-outline-primary:hover {
        background: var(--gradient-accent);
        color: white;
        border-color: transparent;
        box-shadow: 0 8px 25px rgba(79, 172, 254, 0.3);
        transform: translateY(-2px);
    }

    /* Form Layout */
    .form-row {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 15px;
    }

    .form-row .mb-3 {
        margin-bottom: 1rem;
    }

    /* Delete icon in title */
    .delete-title {
        display: flex;
        align-items: center;
        justify-content: center;
        gap: 10px;
        margin-bottom: 25px;
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        .form-container {
            max-width: 95vw;
            padding: 25px 20px;
            max-height: 95vh;
        }

        .form-container h2 {
            font-size: 1.5rem;
            margin-bottom: 20px;
        }

        .train-icon {
            width: 60px;
            height: 60px;
            font-size: 1.8rem;
            margin-bottom: 12px;
        }

        .form-row {
            grid-template-columns: 1fr;
            gap: 0;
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
            font-size: 1.3rem;
        }

        .form-control {
            padding: 8px 12px;
            font-size: 0.85rem;
        }
    }

    /* Custom scrollbar */
    .form-container::-webkit-scrollbar {
        width: 4px;
    }

    .form-container::-webkit-scrollbar-track {
        background: rgba(0,0,0,0.1);
        border-radius: 10px;
    }

    .form-container::-webkit-scrollbar-thumb {
        background: var(--gradient-accent);
        border-radius: 10px;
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
<script>
    window.onload = function() {
        const urlParams = new URLSearchParams(window.location.search);
        if (urlParams.get('success') === '1') {
            alert("Train deleted successfully!");
        } else if (urlParams.get('success') === '2') {
            alert("Train not found!");
        } else if (urlParams.get('success') === '3') {
            alert("An error occurred while deleting train!");
        }
    }

    // Enhanced form submission with loading state
    document.addEventListener('DOMContentLoaded', function() {
        const forms = document.querySelectorAll('form');
        
        forms.forEach(form => {
            form.addEventListener('submit', function() {
                const submitBtn = this.querySelector('button[type="submit"]') || this.querySelector('input[type="submit"]');
                if (submitBtn && submitBtn.textContent.includes('Delete')) {
                    submitBtn.classList.add('btn-loading');
                    submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Deleting Train...';
                }
            });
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

<div class="train-hero">
    <!-- Floating Elements -->
    <div class="floating-elements">
        <div class="floating-icon"><i class="fas fa-train"></i></div>
        <div class="floating-icon"><i class="fas fa-route"></i></div>
        <div class="floating-icon"><i class="fas fa-map-marked-alt"></i></div>
        <div class="floating-icon"><i class="fas fa-compass"></i></div>
        <div class="floating-icon"><i class="fas fa-subway"></i></div>
    </div>

    <div class="form-container">
        <div class="train-icon">
            <i class="fas fa-train"></i>
        </div>
        
        <div class="delete-title">
            <h2><i class="fas fa-trash-alt me-2"></i>Delete Train</h2>
        </div>
        
        <form action="TrainDetailsDeleteServe" method="post">
            <!-- TRAIN NUMBER -->
            <div class="mb-3 text-start">
                <label for="train_no" class="form-label">
                    <i class="fas fa-hashtag"></i> Train Number
                </label>
                <select class="form-control" id="train_no" name="train_no" required>
                    <option value="">-- Select Train Number --</option>
                    <%
                        try {
                            Connection con = new ConnectionUtilities().getConn();
                            Statement st = con.createStatement();
                            ResultSet rs = st.executeQuery("SELECT DISTINCT TRAIN_NO FROM trains ORDER BY TRAIN_NO");
                            while (rs.next()) {
                    %>
                        <option value="<%= rs.getString("TRAIN_NO") %>"><%= rs.getString("TRAIN_NO") %></option>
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

            <div class="form-row">
                <!-- DEPARTURE -->
                <div class="mb-3 text-start">
                    <label for="departure" class="form-label">
                        <i class="fas fa-map-marker-alt"></i> Departure
                    </label>
                    <select class="form-control" id="departure" name="departure" required>
                        <option value="">-- Select Station --</option>
                        <%
                            try {
                                Connection con = new ConnectionUtilities().getConn();
                                Statement st = con.createStatement();
                                ResultSet rs = st.executeQuery("SELECT DISTINCT DEPARTURE FROM trains ORDER BY DEPARTURE");
                                while (rs.next()) {
                        %>
                            <option value="<%= rs.getString("DEPARTURE") %>"><%= rs.getString("DEPARTURE") %></option>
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

                <!-- ARRIVAL -->
                <div class="mb-3 text-start">
                    <label for="arrival" class="form-label">
                        <i class="fas fa-location-dot"></i> Destination
                    </label>
                    <select class="form-control" id="arrival" name="arrival" required>
                        <option value="">-- Select Station --</option>
                        <%
                            try {
                                Connection con = new ConnectionUtilities().getConn();
                                Statement st = con.createStatement();
                                ResultSet rs = st.executeQuery("SELECT DISTINCT ARRIVAL FROM trains ORDER BY ARRIVAL");
                                while (rs.next()) {
                        %>
                            <option value="<%= rs.getString("ARRIVAL") %>"><%= rs.getString("ARRIVAL") %></option>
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
            </div>

            <div class="form-row">
                <!-- DATE -->
                <div class="mb-3 text-start">
                    <label for="travelDate" class="form-label">
                        <i class="fas fa-calendar-alt"></i> Travel Date
                    </label>
                    <input type="date" class="form-control" id="travelDate" name="travelDate" required>
                </div>

                <!-- DEPARTURE TIMEE -->
                <div class="mb-3 text-start">
                    <label for="departure_time" class="form-label">
                        <i class="fas fa-clock"></i> Departure Time
                    </label>
                    <input type="time" class="form-control" id="departure_time" name="departure_time" required>
                </div>
            </div>

            <button type="submit" class="btn btn-danger">
                <i class="fas fa-trash-alt me-2"></i>Delete Train
            </button>
        </form>
        
        <form action="SearchTrain.jsp">
            <div class="text-center">
                <input type="submit" class="btn btn-outline-primary" value="Search Train"/>
            </div>
        </form>
        
        <form action="TrainList.jsp">
            <div class="text-center">
                <input type="submit" class="btn btn-outline-primary" value="Train List"/>
            </div>
        </form>
    </div>
</div>

<script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/js/all.min.js"></script>
</body>
</html>
